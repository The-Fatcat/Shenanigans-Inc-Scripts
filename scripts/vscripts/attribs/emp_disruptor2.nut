
::EMP_Config <- {
	recharge_time       	= 20.0,    	// Time to recharge after  consumed/recalled
	throw_speed         	= 600.0,   	// Base throw velocity
	lifetime            	= 30.0,    	// How long thrown sapper persists if missing `emp sapper lifetime`
	sapper_health       	= 100,     	// Health of Thrown Sapper
	default_radius			= 512.0,	// Default radius if missing `emp sapper radius`
	think_rate_active   	= 0.015,   	// Time between main thinks when sapper is active
	think_rate_default		= 0.05,		// Time between main thinks when sapper is not active
	disable_scan_rate   	= 0.5,     	// How often to scan for buildings to disable (seconds)
	landing_stable_dist 	= 2.0,     	// Max movement in units to count as "stable"
	landing_stable_ticks 	= 3,      	// Consecutive stable ticks to confirm landing
	out_of_bounds_checks 	= 3,      	// How Many times can the thrown sapper "hit" player clip before failing
}

enum EMPState {
	Recharging,
	Thrown,
	Ready
}

::EMP_Thrown_Model <- "models/weapons/c_models/c_remotesap/c_sapper.mdl"
::EMP_Placed_Model <- "models/weapons/c_models/c_remotesap/c_sapper.mdl"

::EMP_ParticleTable <- {
	"Destroy" : {
		[TF_TEAM_RED]  = "ExplosionCore_sapperdestroyed",
		[TF_TEAM_BLUE] = "ExplosionCore_sapperdestroyed",
	}
	"Active" : {
		[TF_TEAM_RED]  = "bot_radio_waves",
		[TF_TEAM_BLUE] = "bot_radio_waves",
	}
	"Activate" : {
		[TF_TEAM_RED]  = "ExplosionCore_sapperdestroyed",
		[TF_TEAM_BLUE] = "ExplosionCore_sapperdestroyed",
	}
	"Idle" : {
		[TF_TEAM_RED]  = "sapper_sentry1_fx",
		[TF_TEAM_BLUE] = "sapper_sentry1_fx",
	}
	"Stunned" : {
		[TF_TEAM_RED] = "sapper_sentry1_fx",
		[TF_TEAM_BLUE] = "sapper_sentry1_fx",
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

if(!("BuildingsTable"in ROOT)) {
	::BuildingsTable <- {
		[0] = [],	// Dispenser
		[1] = [],	// Teleporter
		[2] = [],	// Sentrygun
		// [3] = [], 	// Sapper (useless) 
		[4] = [],	// Jump-Pad
		function CleanUpArray(index) {
			/**@type {[CBaseCombatCharacter]}*/
			local buildings = this[index]
			local invalid = []
			foreach (/**@type {CBaseCombatCharacter}*/building in buildings) {
				if(!IsValidEntity(building))
					invalid.append(building)
			}
			foreach (building in invalid)
				buildings.remove(buildings.find(building))
		}
		function CleanUpAll() {
			CleanUpArray(0)
			CleanUpArray(1)
			CleanUpArray(2)
			CleanUpArray(4)
		}
		/** 
		 * @param {CBaseCombatCharacter} building
		 */
		function AddBuilding(building) {
			this[GetPropInt(building, "m_iObjectType")].append(building)
		}

		/** 
		 * @returns {[CBaseCombatCharacter]}
		 */
		function GetAllBuildings() {
			return this[0].extend(this[1]).extend(this[2]).extend(this[4])
		}
	}
}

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

::RandomizerAttribs <- (Convars.IsConVarOnAllowList("tf2c_randomizer_attributes") && Convars.GetInt("tf2c_randomizer_attributes") != 0)

// function IsRandomizerEnabled()
// 	return RandomizerAttribs
function IsRandomizerEnabled() // we dont plan on random classes anymore (too buggy?)
	return false

Convars.SetChangeCallback("tf2c_randomizer_attributes", function(_name, _oldSVal, _oldFlVal, _newSVal, newFlVal) { RandomizerAttribs = newFlVal != 0 })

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
	if(teamnum < TF_TEAM_RED || teamnum > TF_TEAM_BLUE)
		return "" // fallback
	local section = EMP_ParticleTable[section]
	if(!(teamnum in section))
		return "" // fallback
	
	return section[teamnum]
}

/** 
 * think on the thrown sapper
 * 
 * @param {CBaseAnimating} self
 */
function SapperThink(self)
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
		origin      = self.GetCenter()
	})
	particle.AcceptInput("SetParent", "!activator", self, self)
	particle.AcceptInput("Start", "", null, null)
	data.sapper_particle = particle

	DispatchParticleEffect(GetEMPParticle("Activate", self.GetTeam()), self.GetCenter(), Vector())

	data.last_building_scan = 0.0
}

/** 
 * @param {CBaseEntity} self
 * @param {EMPSapperData} data
 */
function ScanBuildings(self, data) {
	if(data.last_building_scan + 0.2 > Time())
		return
	BuildingsTable.CleanUpAll()
	local buildings = BuildingsTable.GetAllBuildings()

	local center = self.GetCenter()
	local radius = self.GetScriptScope().radius

	// DebugDrawSphereInternal(center, radius, 0, 255, 0, false, 0.2)

	foreach (building in buildings) {
		if(building.GetTeam() == self.GetTeam())
			continue
		local dist = (building.GetCenter() - center).Length()
		if(dist > radius)
			continue

		local scope = building.GetScriptScope()
		if(!("StunRemoveTime" in scope))
			scope.StunRemoveTime <- Time() + 1.0
		else
			scope.StunRemoveTime = Time() + 1.0

		if(!("EMPActive" in scope)) {
			building.SetContextThink("EMP building think", EMPBuildingThink, 0.1)
			scope.EMPActive <- true
			local particle = SpawnEntityFromTable("info_particle_system", {
				targetname  = "emp_stunned_particle_" + UniqueString(),
				effect_name = GetEMPParticle("Stunned", self.GetTeam()),
				origin      = building.GetCenter()
			})
			scope.EMPPaticle <- particle
		}
	}

	data.last_building_scan = Time()
}

/** 
 * @param {CBaseCombatCharacter} self
 */
function EMPBuildingThink(self) {
	local scope = self.GetScriptScope()
	if(scope.StunRemoveTime > Time()) {
		self.AcceptInput("Disable", "", null, null)
		SetPropBool(self, "m_bDisabled", true)
		return 0.2
	}
	self.AcceptInput("Show", "", null, null)
	SetPropBool(self, "m_bDisabled", false)
	if(IsValidEntity(scope.EMPPaticle))
	{
		scope.EMPPaticle.AcceptInput("stop", "", null, null)
		EntFireByHandle(scope.EMPPaticle, "Kill", "", 0.05, null, null)
		scope.EMPPaticle = null
	}
	delete scope.EMPActive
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

	local sapper = self.GetSapper()
	if(sapper)
		sapper.RemoveAttribute("sapper cant sap")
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
	local throwSpeed = EMP_Config.throw_speed * weapon.GetAttribute("emp sapper throw distance", 1.0)
	local playerVel = self.GetAbsVelocity()
	local throwVel = (forward * throwSpeed) + playerVel
	local spawnPos = eyePos + (forward * 16.0)

	// Spawn the thrown sapper physics prop
	local sapper = SpawnEntityFromTable("prop_physics_override", {
		targetname = "emp_sapper_" + self.entindex(),
		model      = EMP_Thrown_Model,
		origin     = spawnPos,
		// angles     = self.EyeAngles()
	})
	if (sapper == null) 
		return false

	local mins = sapper.GetBoundingMins()
	local maxs = sapper.GetBoundingMaxs()
	sapper.SetModelScale(1.15, 0)
	sapper.SetSize(mins * 1.25, maxs * 1.25)
	sapper.PhysicsDestroyObject()
	sapper.PhysicsInitNormal(SOLID_VPHYSICS, 0, false)

	sapper.SetAbsAngles(self.EyeAngles())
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
	sapper.GetScriptScope().lifetime <- Time() + weapon.GetAttribute("emp sapper lifetime", EMP_Config.lifetime)
	sapper.GetScriptScope().radius <- weapon.GetAttribute("emp sapper radius", EMP_Config.default_radius)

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
 * @param {CTFPlayer} self
 * @returns {float}
 */
function EMP_Think(self)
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

	if(!self.IsAlive())
		Data.RemoveSapper()

	local isActive = self.GetActiveWeapon() && (self.GetActiveWeapon().GetClassname() == "tf_weapon_builder")
	local buttons = NetProps.GetPropInt(self, "m_nButtons")

	if(!IsValidEntity(Data.weapon))
		return -1

	if((buttons & IN_RELOAD) && !(Data.last_buttons & IN_RELOAD))
		ProccessReload(self, Data, isActive)
	Data.last_buttons = buttons

	if(Data.state == EMPState.Recharging) {
		if(Data.recharge_end <= Time()) {
			Data.recharge_end = 0
			Data.state = EMPState.Ready
			if(self.GetSapper())
				self.GetSapper().RemoveAttribute("sapper cant sap")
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
	while ((emp = Entities.FindByNameWithin(emp, "emp_sapper_*", center, radius)) != null) 
	{
		EMPS.append(emp)
	}	
	return EMPS
}
function FindEMPs()
{
	local EMPS = []
	local emp = null
	while ((emp = Entities.FindByName(emp, "emp_sapper_*")) != null) 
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
		if(IsValidEntity(sapper) && sapper.GetAttribute("emp sapper", 0) != 0) {
			player.SetContextThink("EMP Sapper", EMP_Think, 0.1)
			scope.EMP_Data.weapon = sapper
		}
		else
			player.SetContextThink("EMP Sapper", null, 0)
	}
	function OnScriptEvent_melee_smack(params)
	{
		local player = params.player
		local weapon = player.GetActiveWeapon()
		if(!IsValidEntity(weapon))
			return

		local name = weapon.GetClassname().slice(10)
		if(name != "wrench" && name != "robot_arm")
		{
			if(weapon.GetAttribute("damage applies to sappers", 0) == 0)
				return
		}

		local range = player.GetMeleeRange(player.IsCrouching() ? 72 : 100)

		// local Emps = FindEMPsInRadius(player.EyePosition(), range)
		local Emps = FindEMPs()

		if(Emps.len() == 0)
			return

		local damage = 65
		damage *= weapon.CallAttributeHook("mult_dmg_vs_buildings", 1.0)
		damage *= weapon.CallAttributeHook("mult_dmg", 1.0)

		foreach (sapper in Emps)
		{
			if(player.GetTeam() == sapper.GetTeam())
				return

			local delta = player.EyePosition() - sapper.GetCenter()
			// DebugDrawLine_vCol(player.EyePosition(), sapper.GetCenter(), Vector(255, 255, 255), false, 5.0)
			if(delta.Length() > range)
				return

			local angle = acos(player.EyeAngles().Forward().Dot(delta.Normalized())) * 180 / PI

			if(angle < 130)
				return
			sapper.SetHealth(sapper.GetHealth() - abs(damage))

			SendGlobalGameEvent("npc_hurt", {
				attacker_player = player.GetUserID()
				entindex = sapper.entindex()
				damageamount = abs(damage)
				health = sapper.GetHealth()
				crit = false
				weaponid = 0
			})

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
		// local building = GetPropEntity(sapper, "m_hBuiltOnEntity")

		/** @type {CTFWeaponBase} */
		local weapon = owner.GetSapper()

		if(!weapon)
			return

		if(weapon.GetAttribute("emp sapper", 0)) {
			sapper.SetModel(EMP_Placed_Model)

			EmitSoundEx({
				sound_name = EMP_SoundTable["Placed"]
				entity = sapper
				sound_level = SNDLVL_80dB
			})
		}
	}
	function OnGameEvent_player_builtobject(params) {
		if(params.index != OBJ_SAPPER)
			BuildingsTable.AddBuilding(EntIndexToHScript(params.index))
	}
}

__CollectGameEventCallbacks(EMPEventTable)