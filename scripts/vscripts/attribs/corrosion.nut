

::CorrosionGameEvents <- {
	function OnGameEvent_post_inventory_application(params) {
		local player = GetPlayerFromUserID(params.userid)

		player.RemoveCorrosion()
		player.SetContextThink("CorrosionThink", CorrosionThink, 0)
	}
	function OnScriptHook_OnTakeDamage(params)
	{
		/** @type {CBaseEntity} */
		local victim = params.const_entity
		/** @type {CBaseEntity|null} */
		local attacker = params.attacker
		// /** @type {CBaseEntity|null} */
		// local inflictor = params.inflictor
		/** @type {CTFWeaponBase} */
		local weapon = params.weapon

		if (!IsValidPlayer(victim) || !IsValidPlayer(attacker))
			return

		if(!IsValidEntity(weapon) || !(weapon instanceof CTFWeaponBase))
			return

		if(weapon.GetAttribute("corrosion on hit", 0) || (weapon.GetAttribute("corrosion on crit", 0) && params.damage_type & DMG_CRITICAL)) {
			victim.MakeCorrosion(attacker, weapon, {"no_color":1})
		}
	}
	function OnGameEvent_take_health(params) {
		local player = EntIndexToHScript(params.entindex)
		if(!IsValidPlayer(player))
			return
		local min_packmult = 0.2
		min_packmult *= player.GetWeaponsAttribute("health from packs increased", 1.0, true)
		min_packmult *= player.GetWeaponsAttribute("health from packs decreased", 1.0, true)
		local pack_amount = player.GetMaxHealth() * min_packmult // small pack
		if(pack_amount < 0.5) // healing for less than half an hp will do nothing anyway
			return

		if(params.amount < pack_amount)
			return // likely not a pack!

		if(!player.RemoveCorrosionFromKit())
			return
		player.RemoveCorrosion()
	}
}
__CollectGameEventCallbacks(CorrosionGameEvents)

// script GetListenServerHost().MakeCorrosion(GetListenServerHost(), null, {"damage add":15, "damage percent":0,"kit removes":true})

/** 
 * @param {CTFPlayer} self
 */
function CorrosionThink(self)
{
	if (!self.HasCorrosion())
		return 0.25
	
	if (self.ShouldRemoveCorrosion())
	{
		self.RemoveCorrosion()
		return 0.25
	}

	/** @type {Corrosion} */
	local Corrosion = self.GetCorrosion()
	if (Corrosion.ShouldUpdate())
		return Corrosion.Tick()

	return 0.25
}


/** 
 * @returns {Corrosion}
 */
function CTFPlayer::GetCorrosion()
{
	ValidateScriptScope()
	local scope = GetScriptScope()
	if (!("Corrosion" in scope))
		scope.Corrosion <- Corrosion(this)

	return scope.Corrosion
}

/** 
 * @returns {bool}
 */
function CTFPlayer::HasCorrosion()
	return GetCorrosion().HasCorrosion()

/**
 * @returns {bool}
 */
function CTFPlayer::ShouldRemoveCorrosion()
	return IsInvincible() || !IsAlive()

/**
 * Remove our Corrosion 
 */
function CTFPlayer::RemoveCorrosion()
	GetCorrosion().RemoveCorrosion()

if (!("__CORROSION_DEBUG" in ROOT))
	::__CORROSION_DEBUG <- false
/**
 * @param {CTFPlayer} 		attacker
 * @param {CTFWeaponBase} 	weapon
 */
function CTFPlayer::MakeCorrosion( attacker, weapon, exdata = false )
{
	if (IsInvincible())
	{
		RemoveCorrosion()
		return;
	}

	if (HasCorrosion())
		return

	if (__CORROSION_DEBUG) PrintToChatAll(format("Made Corrosion on %s", tostring()))


	if(exdata && !("no_color" in exdata))
		SetRenderColor(205, 245, 135)

	// if DmgPerc == 1.0 then it does 100% dmg
	// the default value is normally 0.25%

	/** @type {Corrosion} */
	local corrosion = GetCorrosion()
	corrosion.CreateCorrosion(attacker, weapon, exdata)
}

function CTFPlayer::CanHaveCorrosion()
{
	if (HasCorrosion())
		return false
	if (ShouldRemoveCorrosion())
		return false
	if (IsBot() && HasBotTag("NoCorrode"))
		return false
	return true
}

function IsGasNotValid( gas )
{
	return !GetScope(gas).Attacker || !GetScope(gas).Attacker.IsValid() || GetScope(gas).TimeCreated + 15 <= Time() || IsPointInRespawnRoom(gas.GetOrigin())
}

if (!("GasBombs" in ROOT))
	::GasBombs <- []

function CTFPlayer::MakeCorrosionPuddle()
{
	if (InRespawnRoom())
		return

	for (local i = GasBombs.len() - 1; i >= 0; i--)
	{
		if (!GasBombs[i] || !GasBombs[i].IsValid())
			GasBombs.remove(i)
	}

	if (GasBombs.len() > 3)
	{
		// if your Time() var is above this, then GOD have mercy on you
		local lowest_time = 2e30
		local lowest_bomb_idx = -1
		
		foreach (idx, bomb in GasBombs)
		{
			local bomb_time = GetScope(bomb).TimeCreated
			if (bomb_time < lowest_time)
			{
				lowest_time = bomb_time
				lowest_bomb_idx = idx
			}
		}
		
		if (lowest_bomb_idx != -1)
		{
			local bomb = GasBombs[lowest_bomb_idx]
			if (bomb)
				GetScope(bomb).DestroyGasBomb()
			GasBombs.remove(lowest_bomb_idx)
		}
	}


	local Gasbomb = SpawnEntityFromTable("info_teleport_destination", {targetname = "GasBomb"})
	Gasbomb.SetTeam(GetTeam())
	Gasbomb.SetAbsOrigin(GetOrigin())

	GasBombs.append(Gasbomb)

	local scope = GetScope(Gasbomb)
	local Corrosion = GetCorrosion()

	scope.Weapon 		<- Corrosion.hWeapon
	scope.Attacker 		<- Corrosion.hAttacker
	scope.TimeCreated 	<- Time()
	scope.Particle 		<- SpawnEntityFromTable("info_particle_system", {
		targetname = "GasParticle"
		effect_name = "corrosion_cloud_parent"
		start_active = 1
	})
	scope.Particle.SetAbsOrigin(GetOrigin()+Vector(0, 0, 40))

	local function GasBombThink() {
		if (!self || !self.IsValid())
		{
			if (Particle && Particle.IsValid())
			{
				Particle.AcceptInput("Stop", "", null, null)
				Particle.Destroy()
			}
			
			local idx = GasBombs.find(self)
			if (idx != null) GasBombs.remove(idx)
			return 500
		}

		if (IsGasNotValid(self))
		{
			DestroyGasBomb()
			return 500
		}
		foreach (plr in GetAllPlayers(self.GetTeam() == TF_TEAM_BLUE ? TF_TEAM_RED : TF_TEAM_BLUE, [self.GetOrigin(), 75], true))
			plr.MakeCorrosion(Attacker, Weapon)
		DebugDrawSphere(self.GetOrigin(), Vector(0, 0, 255), 75, false, 0.15)
		return 0.1
	}

	scope.GasBombThink <- GasBombThink

	local function DestroyGasBomb() {
		local idx = GasBombs.find(self)
		if (idx != null) GasBombs.remove(idx)

		if (Particle && Particle.IsValid())
		{
			Particle.AcceptInput("Stop", "", null, null)
			Particle.Destroy()
		}
				
		self.Destroy()
	}

	scope.DestroyGasBomb <- DestroyGasBomb

	AddThinkToEnt(Gasbomb, "GasBombThink")
	return Gasbomb
}

::Invincible_Conds <- [
	TF_COND_PHASE,
	TF_COND_INVULNERABLE,
	TF_COND_INVULNERABLE_WEARINGOFF,
	TF_COND_INVULNERABLE_HIDE_UNLESS_DAMAGED,
	TF_COND_INVULNERABLE_USER_BUFF,
	TF_COND_INVULNERABLE_CARD_EFFECT
]
// Are they [Insert Title card here]
function CTFPlayer::IsInvincible()
{
	foreach (Condition in Invincible_Conds)
		if (InCond(Condition)) return true
	return false
}

function CTFPlayer::RemoveCorrosionFromKit()
{
	if(!HasCorrosion())
		return
	return GetCorrosion().bRemoveOnHeal
}

function ROOT::CreateKillIcon( icon )
{
	if (FindByClassname(null, icon))
		return FindByClassname(null, icon)
	local classicon = SpawnEntityFromTable( "info_target", { classname = icon })
	return classicon;
}

if (!("CORROSION_ICON" in ROOT))
	::CORROSION_ICON <- CreateKillIcon("infection_acid_puddle")

/** @type {class} */
class ::Corrosion {
	/** @type {CTFPlayer|null} */
	m_hOuter 		= null
	bActive 		= false

	/** @type {CTFPlayer|null} */
	hAttacker 		= null
	/** @type {CTFWeaponBase|null} */
	hWeapon 		= null
	flNextTick 		= 0.0
	flTickDur 		= 0.0
	flDmgPerc 		= 0.0
	iDmgAdd 		= 0
	bMakesPuddle 	= false
	bRemoveOnHeal 	= false

	/** 
	 * @param {CTFPlayer} outer
	 */
	constructor(outer)
	{
		if (!IsValidPlayer(m_hOuter))
			m_hOuter = outer
	}	

	/** 
	 * @type {function}
	 * @param {CTFPlayer} attacker
	 * @param {CTFWeaponBase} weapon
	 * @param {table|bool} exdata
	 */
	function CreateCorrosion( attacker, weapon, exdata = false )
	{
		this.hAttacker 		= attacker
		this.hWeapon 		= weapon

		InitVars()

		if (weapon)
		{
			this.flNextTick 	= Time() + weapon.GetAttribute("corrosion tick duration", 1.0)
			this.flTickDur 		= weapon.GetAttribute("corrosion tick duration", 1.0)
			this.flDmgPerc 		= weapon.GetAttribute("corrosion damage percent", 1) / 100.0
			this.iDmgAdd 		= weapon.GetAttribute("corrosion damage add", 10)
			this.bRemoveOnHeal 	= weapon.GetAttribute("corrosion remove from kits", 0) != 0
			// this.bMakesPuddle 	= weapon.GetAttribute("corrosion drop puddle", 0) != 0
			this.bMakesPuddle 	= false // do later!

			if (!IsValidPlayer(this.hAttacker) && weapon instanceof CTFWeaponBase && IsValidPlayer(weapon.GetOwner()))
				this.hAttacker = weapon.GetOwner()

			Enable()
		}
		else if (exdata)
		{
			this.flNextTick		= Time() + ("tick duration" in exdata ? exdata["tick duration"] : 1.0)
			this.flTickDur		= ("tick duration" in exdata ? exdata["tick duration"] : 1.0)
			this.flDmgPerc		= ("damage percent" in exdata ? exdata["damage percent"] : 1) / 100
			this.iDmgAdd		= ("damage add" in exdata ? exdata["damage add"] : 10)
			this.bRemoveOnHeal 	= ("kit removes" in exdata ? exdata["kit removes"] : false)
			// this.bMakesPuddle	= ("drop puddle" in exdata ? true : false)
			this.bMakesPuddle	= false // do later!

			Enable()
		}

		// both a valid attacker && weapon
		// if (IsValidPlayer(attacker) && IsWeaponClass(weapon, "tf_weap"))
			// Enable()
	}

	function Enable()
		bActive = true

	function Disable()
		bActive = false

	function InitVars()
	{
		flNextTick 		= 0.0
		flTickDur 		= 0.0
		flDmgPerc 		= 0.0
		iDmgAdd 		= 0
		bMakesPuddle 	= false
	}

	function InitAllVars()
	{
		/** @type {CTFPlayer|null} */
		hAttacker 		= null
		/** @type {CTFWeaponBase|null} */
		hWeapon 		= null
		flNextTick 		= 0.0
		flTickDur 		= 0.0
		flDmgPerc 		= 0.0
		iDmgAdd 		= 0
		bMakesPuddle 	= false
	}

	/** 
	 * Is this Corrosion Active
	 * @returns {bool}
	 */
	function HasCorrosion()
		return bActive

	/** 
	 * Should we remove our corrosion
	 * @returns {bool}
	 */
	function ShouldRemoveCorrosion()
		return m_hOuter.ShouldRemoveCorrosion()
	
	/** 
	 * Disable and Clear our vars
	 */
	function RemoveCorrosion()
	{
		bActive = false
		InitVars() // forget about old if we remove
	}


	/** 
	 * Return if we should process a corrosion tick
	 * @returns {bool}
	 */
	function ShouldUpdate()
	{
		return Time() >= flNextTick
	}

	/** 
	 * Process a Damage Tick
	 * 
	 * @returns {float} when the next tick will happen
	 */
	function Tick()
	{
		if (!HasCorrosion())
			return 0.1
		if (ShouldRemoveCorrosion()) {
			RemoveCorrosion()
			return 0.1
		}
			
		
		flNextTick = Time() + flTickDur
		
		local damage = (iDmgAdd + (m_hOuter.GetMaxHealth() * flDmgPerc))

		// so if we suspect the defaults of 250 add and 0.25 percent, than
		// if we have 20000 hp, we are doing ( 250 + (20000 * (0.25/100)))
		// or ( dmg_add + ( max_hp * ( percent/100 ) ) )
		// but no / 100 since that was handled in MakeCorrosion
		// so the final amount would be (250 + 50) or 300

		if (__CORROSION_DEBUG) printf("%s took Corrosion Damage! Attacker : %s, Weapon : %s, Damage : %f\n", 
			m_hOuter.tostring(), hAttacker.tostring(), hWeapon.tostring(), damage)
		if (!CORROSION_ICON || !CORROSION_ICON.IsValid())
			CORROSION_ICON = CreateKillIcon("infection_acid_puddle")
		m_hOuter.TakeDamageCustom(CORROSION_ICON, hAttacker, hWeapon, Vector(), Vector(), damage, DMG_GENERIC|DMG_PREVENT_PHYSICS_FORCE, 0)

		return flTickDur
	}
}