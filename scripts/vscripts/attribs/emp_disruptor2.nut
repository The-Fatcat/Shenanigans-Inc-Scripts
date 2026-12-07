
if("FATCATLIB_PREFIX" in getroottable()) {
function FormatVector(vector, places = 3)
{
	local str = ("%.0"+places+"f ") + ("%.0"+places+"f ") + ("%.0"+places+"f")
	return format(str, vector.x, vector.y, vector.z)
}
GetListenServerHost().AddPreservedThink(function() {
	local str = "EMP Data:\n"
	if(!("EMP_Data" in GetScope(self)))
	{
		self.PrintToHud("No Data")
		return 0.25
	}
	local Data = GetScope(self).EMP_Data
	foreach (k, v in Data) {
		local temp_v = v
		if(typeof v == "Vector")
			temp_v = FormatVector(v)
		str += ("\t" + k + " : " + temp_v + "\n")
	}
	self.PrintToHud(str)
}, "print_scope")

GetListenServerHost().RemoveThink("print_scope")
}

// DELETE ABOVE LATER
::EMP_Config <- {
	recharge_time       	= 20.0,    	// Time to recharge after  consumed/recalled
	throw_speed         	= 600.0,   	// Base throw velocity
	lifetime            	= 30.0,    	// How long thrown sapper persists if missing `emp_sapper_lifetime`
	sapper_health       	= 100,     	// Health of Thrown Sapper
	default_radius			= 512.0,	// Default radius if missing `emp_sapper_radius`
	think_rate_active   	= 0.015,   	// Time between main thinks when sapper is active
	think_rate_default		= 0.05,		// Time between main thinks when sapper is not active
	disable_scan_rate   	= 0.5,     	// How often to scan for buildings to disable (seconds)
	landing_stable_dist 	= 2.0,     	// Max movement in units to count as "stable"
	landing_stable_ticks 	= 3,      	// Consecutive stable ticks to confirm landing
	out_of_bounds_checks 	= 3,      	// How Many times can the thrown sapper "hit" player clip before failing
}


::SLOT_PRIMARY   	<- 0
::SLOT_SECONDARY 	<- 1
::SLOT_MELEE     	<- 2
::SLOT_UTILITY   	<- 3
::SLOT_BUILDING  	<- 4
::SLOT_PDA       	<- 5
::SLOT_PDA2      	<- 6

::IN_RELOAD    		<- 8192

::TF_COND_STEALTHED <- 4

::TF_TEAM_RED <- 2
::TF_TEAM_BLU <- 3
::TF_TEAM_GRN <- 4
::TF_TEAM_YLW <- 5


enum EMPState {
	Recharging,
	Thrown,
	Ready
}

::EMP_Thrown_Model <- "models/weapons/c_models/c_remotesap/c_sapper.mdl"
::EMP_Placed_Model <- "models/weapons/c_models/c_remotesap/c_sapper.mdl"

::EMP_ParticleTable <- {
	"Destroy" : {
		[TF_TEAM_RED] = "ExplosionCore_sapperdestroyed",
		[TF_TEAM_BLU] = "ExplosionCore_sapperdestroyed",
		[TF_TEAM_GRN] = "ExplosionCore_sapperdestroyed",
		[TF_TEAM_YLW] = "ExplosionCore_sapperdestroyed",
	}
	"Active" : {
		[TF_TEAM_RED] = "bot_radio_waves",
		[TF_TEAM_BLU] = "bot_radio_waves",
		[TF_TEAM_GRN] = "bot_radio_waves",
		[TF_TEAM_YLW] = "bot_radio_waves",
	}
	"Activate" : {
		[TF_TEAM_RED] = "ExplosionCore_sapperdestroyed",
		[TF_TEAM_BLU] = "ExplosionCore_sapperdestroyed",
		[TF_TEAM_GRN] = "ExplosionCore_sapperdestroyed",
		[TF_TEAM_YLW] = "ExplosionCore_sapperdestroyed",
	}
	"Idle" : {
		[TF_TEAM_RED] = "sapper_sentry1_fx",
		[TF_TEAM_BLU] = "sapper_sentry1_fx",
		[TF_TEAM_GRN] = "sapper_sentry1_fx",
		[TF_TEAM_YLW] = "sapper_sentry1_fx",
	}
}

::EMP_SoundTable <- {
	"Throw" 	: "weapons/intermission_throw.wav"
	"Land" 		: "weapons/sapper_plant.wav"
	"Activate" 	: "weapons/emp_activate.wav" // does not exist?
	"Recall" 	: "weapons/sapper_removed.wav"
	"Destroy" 	: "weapons/sapper_removed.wav"
	"Ready" 	: ""
	"Placed" 	: "weapons/emp_sap.wav"		// does not exist?
	"Denied" 	: "weapons/sapper_removed.wav"
	"Building"	: "weapons/emp_zap.wav"		// does not exist?
}

foreach (_name, sound in EMP_SoundTable)
	PrecacheSound(sound)

// i like classes
class ::EMPSapperData {
	/**
	 * State of sapper
	 * 
	 * uses `EMPState` enum
	 * @type {integer}
	*/
	state = EMPState.Ready

	/**
	 * Sapper weapon
	 * @type {CTFWeaponBase}
	*/
	weapon = null
	/**
	 * Thrown Sapper
	 * @type {CBaseAnimating}
	*/
	sapper = null
	/**
	 * Thrown Sapper's particle
	 * @type {CBaseEntity}
	*/
	sapper_particle = null

	/**
	 * Have we landed stable
	 * @type {boolean}
	 */
	landed = false

	/**
	 * How many updates have we been inside a clip brush
	 * @type {integer}
	 */
	in_wall_checks = 0

	/**
	 * How many stable landings have we had recently
	 * @type {integer}
	 */
	stable_landings = 0

	/**
	 * Last position to calculate Stable landing from
	 * @type {Vector}
	 */
	sapper_last_pos = null

	/**
	 * Timestamp of last scan for buildings
	 * @type {float}
	 */
	last_building_scan = 0.0

	/**
	 * Timestamp when the recharge ends
	 * @type {float}
	 */
	recharge_end = 0.0

	/**
	 * Timestamp when the hud was updated
	 * @type {float}
	 */
	last_hud_update = 0.0

	/**
	 * Last buttons we checks
	 * @type {int}
	 */
	last_buttons = 0

	constructor() { // init all data so that its a class instance
		this.state 				= EMPState.Ready
		this.weapon 			= null
		this.sapper 			= null
		this.sapper_particle 	= null
		this.landed 			= false
		this.in_wall_checks 	= 0
		this.stable_landings 	= 0
		this.sapper_last_pos 	= Vector()
		this.last_building_scan = 0.0
		this.recharge_end 		= 0.0
		this.last_hud_update 	= 0.0
		this.last_buttons 		= 0
	}

	/** 
	 * @param {CBaseAnimating} _sapper
	 */
	function ThrowSapper(_sapper)
	{
		sapper    			= _sapper
		state 				= EMPState.Thrown
		sapper_last_pos 	= sapper.GetOrigin()
		landed 				= false
		in_wall_checks 		= 0
		stable_landings 	= 0
		last_building_scan 	= 0.0
	}

	function RemoveSapper()
	{
		sapper 			= null
		if(IsValidEntity(sapper_particle))
			sapper_particle.Kill()
		sapper_particle = null

		state 			= EMPState.Recharging
		recharge_end 	= Time() + EMP_Config.recharge_time
	}
}

/** 
 * @param {string} string
 */
function PurgeString(string) {
	local temp = CreateByClassname( "info_null" )
	SetPropString( temp, "m_iName", string )
	SetPropBool(temp, "m_bForcePurgeFixedupStrings", true)
	temp.DispatchSpawn()
}


// function IsRandomizerEnabled()
// 	return 	(Convars.IsConVarOnAllowList("tf2c_randomizer_attributes") && Convars.GetInt("tf2c_randomizer_attributes") != 0) ||
// 			(Convars.IsConVarOnAllowList("tf2c_randomizer_items") && Convars.GetInt("tf2c_randomizer_items"))
function IsRandomizerEnabled()
	return 	(Convars.IsConVarOnAllowList("tf2c_randomizer_classes") && Convars.GetInt("tf2c_randomizer_classes") != 0) ||
			(Convars.IsConVarOnAllowList("tf2c_randomizer_items") && Convars.GetInt("tf2c_randomizer_items"))

function IsInsideSpawnRoom(ent)
{
	local SpawnRoom = null
	while ((SpawnRoom = Entities.FindByClassname(SpawnRoom, "func_respawnroom")) != null) 
	{
		if(SpawnRoom.PointIsWithin(ent.GetOrigin()))
			return true
	}	
	return false
}

/** 
 * @type {function}
 * @param {CBaseEntity} ent
 * @param {EMPSapperData} data
 * @returns {bool}
 */
function IsTouchingOutOfBounds(ent, data)
{
	local origin = ent.GetOrigin()
	local endpos = origin + Vector(0, 0, 1)
	local trace = TraceHullComplex(origin, endpos, Vector(-4, -4, -4), Vector(4, 4, 4), ent, CONTENTS_PLAYERCLIP, 0)
	if(trace.DidHit() && ++data.in_wall_checks > EMP_Config.out_of_bounds_checks)
		return true
	// Need Last Pos check here!

	trace = TraceLineComplex(origin, origin + Vector(0, 0, 8192), ent, MASK_SOLID, 0)
	if(!trace.DidHit())
		return true

	return false
}

/** 
 * @param {string} section
 * @param {integer} teamnum
 * @returns {string}
 */
function GetEMPParticle(section, teamnum)
{
	if(teamnum < TF_TEAM_RED || teamnum > TF_TEAM_YLW)
		return "" // fallback
	return EMP_ParticleTable[section][teamnum]
}

/** 
 * think on the thrown sapper
 * 
 * @param {CBaseEntity} self
 */
function SapperThink(self = null)
{
	if(!IsValidEntity(self))
		return
	local owner = self.GetOwner()
	/** @type {EMPSapperData} */
	local data = owner.GetScriptScope().EMP_Data

	if(IsInsideSpawnRoom(self)) {
		return SapperInvalidArea(owner, "enemy spawn")
	}
		
	if(IsTouchingOutOfBounds(self, data)) {
		return SapperInvalidArea(owner, "out of bounds")
	}
	
	if(Time() >= self.GetScriptScope().lifetime) {
		RemoveThrownSapper(owner, false)
		// start recharge
		return -1
	}

	CheckLanding(self, data)

	ScanBuildings(self, data)

	return 0.015
}

/** 
 * @param {CBaseEntity} self
 * @param {EMPSapperData} data
 */
function CheckLanding(self, data)
{
	if(data.landed)
		return
	if(!IsValidEntity(self))
		return

	local current_pos = self.GetOrigin()
	local last_pos = data.sapper_last_pos

	local difference = current_pos - last_pos
	local delta = difference.Length()

	if(delta < EMP_Config.landing_stable_dist)
		data.stable_landings++

	data.sapper_last_pos = current_pos

	if(data.stable_landings < EMP_Config.landing_stable_ticks)
		return

	data.landed = true

	// play activation sound
	
	if(IsValidEntity(data.sapper_particle)) {
		data.sapper_particle.AcceptInput("Stop", "", null, null)
		EntFireByHandle(data.sapper_particle, "Kill", "", 0.1, null, null)
	}
	data.sapper_particle = null

	local particle = SpawnEntityFromTable("info_particle_system", {
		targetname  = "emp_particle_" + UniqueString(),
		effect_name = GetEMPParticle("Active", self.GetTeam()),
		origin      = current_pos
	})
	particle.AcceptInput("SetParent", "!activator", self, self)
	particle.AcceptInput("Start", "", null, null)
	data.sapper_particle = particle

	DispatchParticleEffect(GetEMPParticle("Activate", self.GetTeam()), current_pos, Vector())

	data.last_building_scan = 0.0
}

/** 
 * @param {CBaseEntity} self
 * @param {EMPSapperData} data
 */
function ScanBuildings(self, data) {
	local buildings = []
	// EntitiesInSphere()
}

function SapperInvalidArea(self, reason)
{
	/** @type {EMPSapperData} */
	local data = self.GetScriptScope().EMP_Data
	local sapper = data.sapper

	if (IsValidEntity(sapper)) {
		EmitSoundEx({
			sound_name = EMP_SoundTable["Denied"]
			entity = sapper
			origin = sapper.GetOrigin()
			sound_level = SNDLVL_80dB
		})
		DispatchParticleEffect(GetEMPParticle("Destroy", self.GetTeam()), sapper.GetOrigin(), Vector())
	}

	ClientPrint(self, 4, "Disruptor hit " + reason + " - returned!")
	// ED_ReenableAllBuildings(data)
	RemoveThrownSapper(self, false, false)
	data.state = EMPState.Ready
	data.recharge_end = 0.0
	if(self.GetSapper())
		self.GetSapper().RemoveAttribute("sapper cant sap")
}

/** 
 * @param {CTFPlayer} self
 * @param {CTFWeaponBase} weapon
 * @param {EMPSapperData} data
 * @returns {bool} wether is was successful
 */
function ThrowEMP(self, weapon, data)
{
	if(!IsValidEntity(weapon) || !IsValidPlayer(self))
		return false
	// Clean up any existing thrown sapper
	// ED_ReenableAllBuildings(data)
	RemoveThrownSapper(self, false)

	local eyePos = self.EyePosition()
	local forward = self.EyeAngles().Forward()
	local throwSpeed = EMP_Config.throw_speed * weapon.GetAttribute("emp_sapper_throw_distance", 1.0)
	local playerVel = self.GetAbsVelocity()
	local throwVel = (forward * throwSpeed) + playerVel
	local spawnPos = eyePos + (forward * 16.0)

	// Spawn the thrown sapper physics prop
	local sapper = SpawnEntityFromTable("prop_physics_override", {
		targetname = "emp_sapper_" + self.entindex(),
		model      = EMP_Thrown_Model,
		origin     = spawnPos,
		angles     = self.EyeAngles()
	})
	if (sapper == null) 
		return false

	sapper.SetOwner(self)
	sapper.SetTeam(self.GetTeam())
	sapper.SetHealth(EMP_Config.sapper_health)
	sapper.SetMaxHealth(EMP_Config.sapper_health)
   	sapper.SetCollisionGroup(COLLISION_GROUP_DEBRIS_TRIGGER)
   	sapper.SetMass(100.0)

	NetProps.SetPropInt(sapper, "m_takedamage", DAMAGE_EVENTS_ONLY)

	sapper.Teleport(true, spawnPos, true, self.EyeAngles(), true, throwVel)
	sapper.SetAngularVelocity(300.0, 200.0, 0.0)

	sapper.ValidateScriptScope()
	sapper.SetContextThink("SapperThink", SapperThink, 0.05)
	sapper.GetScriptScope().lifetime <- Time() + weapon.GetAttribute("emp_sapper_lifetime", EMP_Config.lifetime)
	sapper.GetScriptScope().radius <- weapon.GetAttribute("emp_sapper_radius", EMP_Config.default_radius)

	local particle = SpawnEntityFromTable("info_particle_system", {
		targetname  = "emp_particle_" + UniqueString(),
		effect_name = GetEMPParticle("Idle", sapper.GetTeam()),
		origin      = sapper.GetOrigin()
	})
	particle.AcceptInput("SetParent", "!activator", sapper, sapper)
	particle.AcceptInput("Start", "", null, null)
	data.sapper_particle = particle

	data.ThrowSapper(sapper)

	EmitSoundEx({
		sound_name = EMP_SoundTable["Throw"]
		entity = self
		sound_level = SNDLVL_80dB
	})

	weapon.AddAttribute("sapper cant sap", 1, 0)
	// --- Effects ---
	// Reset ambient sound state (will start playing once sapper lands)
	// data.ambientSoundCurrent = ""
	// data.ambientSoundEnd = 0.0
	// data.lastBuildingSapSound = 0.0

	return true
}

/** 
 * @param {CTFPlayer} self
 * @param {bool} recalled
 * @param {bool} play_sound
 */
function RemoveThrownSapper(self, recalled = true, play_sound = true)
{
	/** @type {EMPSapperData} */
	local Data = self.GetScriptScope().EMP_Data
	local sapper = Data.sapper
	
	if(IsValidEntity(sapper))
	{
		if(play_sound) {
			local soundname = EMP_SoundTable["Destroy"]
			if(recalled)
				soundname = EMP_SoundTable["Recall"]
			EmitSoundEx({
				sound_name = soundname
				entity = sapper
				origin = sapper.GetOrigin()
				sound_level = SNDLVL_80dB
			})
		}
		DispatchParticleEffect(GetEMPParticle("Destroy", self.GetTeam()), sapper.GetOrigin(), Vector())
		EntFireByHandle(sapper, "Kill", null, 0.05, null, null)
	}

	Data.RemoveSapper()
}

/** 
 * @param {CTFPlayer} self
 * @param {EMPSapperData} data
 */
function ProccessReload(self, data, isActive)
{
	if(self.InCond(TF_COND_STEALTHED))
		return

	switch (data.state) {
	case EMPState.Ready:
		if(self.IsInSpawn())
			return ClientPrint(self, 4, "Cannot throw from spawn!")
		if(!isActive)
			return

		ThrowEMP(self, self.GetActiveWeapon(), data)
	break
	case EMPState.Thrown:
		if(data.landed == false)
			return
		ClientPrint(self, 4, "Sapper recalled!")
		RemoveThrownSapper(self)
		data.state = EMPState.Recharging
	}
}

/** 
 * @type {function}
 * @param {CTFPlayer} self
 * @param {EMPSapperData} data
 */
function CleanupEMP(self, data)
{

}

/** 
 * @param {CTFPlayer} self
 * @returns {float}
 */
function EMP_Think(self = null)
{
	if(!IsValidEntity(self))
		return -1

	if(!IsRandomizerEnabled()) {
		if(self.GetPlayerClass() != TF_CLASS_SPY) {
			self.DisplayHudText("", "255 180 180", [0.8, 0.8], 0.7, 3)
			return -1
		}
	}


	/** @type {EMPSapperData} */
	local Data = self.GetScriptScope().EMP_Data
	local isActive = self.GetActiveWeapon() && (self.GetActiveWeapon().GetClassname() == "tf_weapon_builder")
	local buttons = NetProps.GetPropInt(self, "m_nButtons")

	if(!IsValidEntity(Data.weapon))
		return -1

	if((buttons & IN_RELOAD) && !(Data.last_buttons & IN_RELOAD))
		ProccessReload(self, Data, isActive)
	Data.last_buttons = buttons

	if(Data.state == EMPState.Ready) {
	}
	else {
		if(Data.state == EMPState.Recharging) {
			if(Data.recharge_end <= Time()) {
				Data.recharge_end = 0
				Data.state = EMPState.Ready
				if(self.GetSapper())
					self.GetSapper().RemoveAttribute("sapper cant sap")
			}
		}
	}

	if(Data.last_hud_update <= Time() - 0.25) {
		Data.last_hud_update = Time()

		local text = "SAPPER: "
		if(Data.state == EMPState.Recharging) {
			text = format("SAPPER: %d%%", 100 - ((Data.recharge_end - Time()) / EMP_Config.recharge_time / 0.01).tointeger())
		}
		else if(Data.state == EMPState.Thrown) {
			if(Data.landed)
				text = "SAPPER: ACTIVE [R=Recall]"
			else
				text = "SAPPER: IN FLIGHT..."
		}
		else if(Data.state == EMPState.Ready)
			text = "SAPPER: READY"

		// (message, color = "255 255 255", pos = [-1, -1], holdtime = 0.5, channel = 1)
		self.DisplayHudText(text, "255 180 180", [0.8, 0.8], 0.7, 3)
	}


	// dont need to think EVERY tick if its not even active
	// (fail), forgot that reload needs to be checked
	local delay = Data.state == EMPState.Ready && isActive ? EMP_Config.think_rate_active : EMP_Config.think_rate_default
	return delay
}

function FindEMPsInRadius(center, radius)
{
	local EMPS = []
	local emp = null
	while ((emp = Entities.FindByClassnameWithin(emp, "emp_sapper_*", center, radius)) != null) 
	{
		EMPS.append(emp)
	}	
	return EMPS
}


::EMPEventTable <- {
	function OnGameEvent_post_inventory_application(params)
	{
		local player = GetPlayerFromUserID(params.userid)
		player.ValidateScriptScope()
		local scope = player.GetScriptScope()

		if(!("EMP_Data" in scope)) {
			scope.EMP_Data <- EMPSapperData()
		}
		else {
			RemoveThrownSapper(player, false)
			scope.EMP_Data.state = EMPState.Ready
			scope.EMP_Data.recharge_end = 0
			// PERFORM CLEANUP HERE
		}
		local sapper = player.GetWeaponBySlot(SLOT_SECONDARY)
		if(IsValidEntity(sapper) && sapper.GetAttribute("emp_sapper", 0) != 0) {
			player.SetContextThink("EMP Sapper", EMP_Think, 0.1)
			scope.EMP_Data.weapon = sapper
		}
		else
			player.SetContextThink("EMP Sapper", null, 0)
	}
	function OnScriptEvent_melee_smack(params)
	{
		local player = params.player
		if(!player.IsAlive())
			return

		local weapon = player.GetActiveWeapon()
		if(!IsValidEntity(weapon) || weapon.GetSlot() != SLOT_MELEE)
			return

		local name = weapon.GetClassname().slice(10)
		if((name != "wrench" && name != "robot_arm"))
		{
			if(weapon.GetAttribute("damage applies to sappers", 0) == 0)
				return
		}

		local range = player.GetMeleeRange(60)

		local Emps = FindEMPsInRadius(player.EyePosition(), range)

		if(Emps.len() == 0)
			return

		local damage = 65
		damage *= weapon.GetAttribute("dmg penalty vs buildings", 1.0)
		damage *= weapon.GetAttribute("dmg bonus vs buildings", 1.0)

		foreach (sapper in Emps)
		{
			if(player.GetTeam() == sapper.GetTeam())
				return

			local delta = player.EyePosition() - sapper.GetOrigin()
			if(delta.Length() > range)
				return

			delta.Norm()
			local angle = acos(player.EyeAngles().Forward().Dot(delta)) * 180 / PI

			if(angle < 130)
				return
			sapper.SetHealth(sapper.GetHealth() - abs(damage))

			if(sapper.GetHealth() <= 0)
				RemoveThrownSapper(sapper.GetOwner(), false)
		}
	}
	function OnGameEvent_player_sapped_object(params) {
		/* 
		userid (short) - user ID of the spy
		ownerid (short) - user ID of the building owner
		object (byte)
		sapperid (short) - index of the sapper
		 */
		local owner = GetPlayerFromUserID(params.userid)
		local sapper = EntIndexToHScript(params.sapperid)
		local building = GetPropEntity(sapper, "m_hBuiltOnEntity")
		/** @type {CTFWeaponBase} */
		local weapon = owner.GetSapper()

		if(!weapon)
			return

		if(weapon.GetAttribute("emp_sapper", 0)) {
			sapper.SetModel(EMP_Placed_Model)

			EmitSoundEx({
				sound_name = EMP_SoundTable["Placed"]
				entity = sapper
				sound_level = SNDLVL_80dB
			})
		}
	}
}

__CollectGameEventCallbacks(EMPEventTable)

// REMOVE WHEN DONE
::Host <- GetListenServerHost()
GetListenServerHost().ValidateScriptScope()
GetListenServerHost().GetScriptScope().EMP_Data <- EMPSapperData()