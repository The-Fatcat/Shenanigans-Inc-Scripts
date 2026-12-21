// Ficool2's Tracefilter library is needed!


::isDebug <- false
::DebugTrace <- false
// ::FLAME_MASK <- CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_MONSTER|CONTENTS_GRATE|CONTENTS_BLOCKLOS
// ::FLAME_MASK <- MASK_SHOT_HULL

local DMG_SENTRY_BURN = DMG_PLASMA|DMG_PREVENT_PHYSICS_FORCE

// Damage
const FLAME_SENTRY_DAMAGE = 15
const FLAME_SENTRY_WRANGLE_MULT = 1.5
const FLAME_SENTRY_DAMAGE_DELAY = 0.1
const FLAME_SENTRY_AMMO_DRAIN_DELAY = 0.3

// Sound
const FLAME_SENTRY_SOUND = "misc/flame_engulf.wav"
const FLAME_SENTRY_SOUND_EMIT_RATE = 0.025
PrecacheScriptSound("vox/null")

::FlameSentryEvents <- {
	function OnGameEvent_player_builtobject(params) {
		local player = GetPlayerFromUserID(params.userid)
		if(!IsValidPlayer(player))
			return
		if(params.object != OBJ_SENTRY)
			return
		/** @type {CBaseAnimating|null} */
		local sentry = EntIndexToHScript(params.index)

		if (!player.WeaponsHaveAttribute("Flamethrower sentry", 0))
			return

		if (GetPropBool(sentry, "m_bDisposableBuilding") == true)
			return

		sentry.ValidateScriptScope()
		local scope = sentry.GetScriptScope()
		scope.NextDamageTime <- 0.0
		scope.NextSoundEmit <- 0.0
		scope.NextEntClear <- 0.0
		scope.NextAmmoUse <- 0.0
		scope.flame_particle <- null
		scope.PendingEntities <- []

		sentry.SetContextThink("FlameSentry", FlameSentry, 0)
		Hooks.Add(scope, "UpdateOnRemove", FlameSentryRemoved, "FlameSentryRemoved")
		Hooks.Add(scope, "FireBullets", UndoSentryBullet, "FlameSentryBullet")
		Hooks.Add(scope, "ModifyEmitSoundParams", UndoSentryShootSound, "FlameSentrySound")
	}
}
__CollectGameEventCallbacks(FlameSentryEvents)

/** 
 * @var {CBaseAnimating} self
 */
function FlameSentryRemoved() {
	local scope = self.GetScriptScope()
	if("flame_particle" in scope && IsValidEntity(scope.flame_particle)) {
		scope.flame_particle.AcceptInput("Stop", "", null, null)
		scope.flame_particle.SetContextThink("ContextKill", ContextKill, 0.05)
	}
}
/** 
 * @var {CBaseAnimating} self
 */
function UndoSentryBullet(_info) {
	SetPropInt(self, "m_iAmmoShells", GetPropInt(self, "m_iAmmoShells") + 1)
	return false
}
/** 
 * @var {CBaseAnimating} self
 */
function UndoSentryShootSound(params) {
	local name = params.GetSoundName()
	// if(name != "misc/flame_engulf.wav")
		// printl(params.GetSoundName())
	if(name == "Building_Sentrygun.ShaftFire" || name == "Building_Sentrygun.Fire") {
		params.SetVolume(0.0)
		params.SetSoundName("vox/null")
	}
}

Entities.EnableEntityListening()

/** 
 * @param {CBaseAnimating} self
 */
function FlameParticleThink(self) {
	local owner = self.GetOwner()
	if(!IsValidEntity(owner)) {
		self.AcceptInput("Stop", "", null, null)
		self.SetContextThink("ContextKill", ContextKill, 0.05)
		return
	}
	return 0.25
}

function ContextKill(self) {
	if(IsValidEntity(self))
		self.Kill()
}

//////////
/** 
 * @type {function}
 * @param {CBaseAnimating} self
 */
function FlameSentry(self)
{
	if (!self || !self.IsValid())
		return

	local scope = self.GetScriptScope()

	if (GetPropBool(self, "m_bBuilding") || GetPropBool(self, "m_bCarried")) {
		if(IsValidEntity(scope.flame_particle))
			scope.flame_particle.AcceptInput("Stop", "", null, null)
		
		return 0.015
	}


	// Netprop related veriables
	local owner = GetPropEntity(self, "m_hBuilder")
	local m_iShells = GetPropInt(self, "m_iAmmoShells")
	local m_iState = GetPropInt(self, "m_iState")

	// Object related variables
	local Angle 	= QAngle((GetPropFloatArray(self, "m_flPoseParameter", 0) * -100 + 50) * DEG2RAD, (GetPropFloatArray(self, "m_flPoseParameter", 1) * -360 + 180 + self.GetAbsAngles().y) * DEG2RAD, 0)
	local flPitch 	= Angle.Pitch()
	local flYaw 	= Angle.Yaw()
	local vecOffset = Vector(0, 0, 8)
	local vecEyePos = self.EyePosition()+vecOffset

	if(!IsDedicatedServer() && DebugTrace) {
		local test_ang = Angle * (RAD2DEG)
		DebugDrawLine_vCol(vecEyePos, vecEyePos-vecOffset + (test_ang.Forward()*1100), Vector(0, 255, 0), false, 0.03)
	}
		

	local CanDealDamage = scope.NextDamageTime <= Time()

	local function IsValidEnemy(enemy)
		return ["player", "tank_boss", "obj_dispenser", "obj_sentrygun", "obj_teleporter"].find(enemy.GetClassname()) != null && AreEnemies(self, enemy)

	///////////
	// Trace //
	///////////
	local endpos = vecEyePos + (Vector(cos(flPitch) * cos(flYaw), cos(flPitch) * sin(flYaw), -sin(flPitch)) * 600)-vecOffset
	local trace = {
		start = vecEyePos
		end = endpos
		endpos = endpos
		hullmin = Vector(-15, -15, -15)
		hullmax = Vector(15, 15, 15)
		mask = MASK_SHOT_HULL
		ignore = self
		filter = function( entity )
		{
			if (IsValidEnemy(entity)) return TRACE_OK_CONTINUE
			else return TRACE_CONTINUE
		}
	}

	if(scope.NextEntClear <= Time()) {
		scope.PendingEntities.clear()
		scope.NextEntClear = Time() + 0.1
	}


	TraceHullGather(trace)
	foreach (_, hit in trace.hits)
	{
		if(scope.PendingEntities.find(hit.enthit) == null)
			scope.PendingEntities.append(hit.enthit)
	}

	if (IsListenServer() && DebugTrace) DrawTraceHull(trace, 0.033)

	////////////
	// Damage //
	////////////
	local IsWrangled = GetPropBool(self, "m_bPlayerControlled")
	local IsFiring = false

	if (IsWrangled && owner.IsPressingButton(IN_ATTACK) && owner.GetActiveWeaponSlot() == SLOT_SECONDARY) // slot check may be bad!
		IsFiring = true
	else if (!IsWrangled && m_iState == 2)
		IsFiring = true

	if (m_iShells != 0 && IsFiring && CanDealDamage)
	{
		if (!IsValidEntity(scope.flame_particle))
		{
			scope.flame_particle = SpawnEntityFromTable("info_particle_system", {
				targetname = "Sentry_flame"
				effect_name = "sentry_flamethrower"
				start_active = 1
			})
			scope.flame_particle.SetAbsOrigin(vecEyePos)
			scope.flame_particle.SetOwner(self)
			scope.flame_particle.SetContextThink("FuckYourFlame", FlameParticleThink, 0)
		}

		if (isDebug == false && m_iShells > 0 && scope.NextAmmoUse <= Time()) {
			m_iShells--
			scope.NextAmmoUse = Time() + FLAME_SENTRY_AMMO_DRAIN_DELAY
		}
		SetPropInt(self, "m_iAmmoShells", m_iShells)


		scope.NextDamageTime = Time() + FLAME_SENTRY_DAMAGE_DELAY
		foreach (/**@type {CBaseEntity}*/entity in scope.PendingEntities)
		{
			if (!owner || !owner.IsValid())
				break

			if (entity.IsPlayer())
				entity.AddCondEx(TF_COND_GAS, 1, owner) // sigara does not want!
			entity.TakeDamageCustom(self, owner, owner.GetWeaponBySlot(SLOT_MELEE), Vector(), Vector(), IsWrangled ? FLAME_SENTRY_DAMAGE * FLAME_SENTRY_WRANGLE_MULT : FLAME_SENTRY_DAMAGE, DMG_SENTRY_BURN, TF_DMG_CUSTOM_BURNING)
		}
		scope.PendingEntities.clear()
		scope.NextEntClear = Time() + 0.1

		if (scope.NextSoundEmit <= Time())
		{
			PrecacheSound(FLAME_SENTRY_SOUND)

			if (!self.IsValid())
				return

			EmitSoundEx({
				sound_name = FLAME_SENTRY_SOUND
				channel = 1
				sound_level = 80
				entity = self
				origin = self.EyePosition()
				flags = 16
				delay = -0.3
			})
			scope.NextSoundEmit = Time() + FLAME_SENTRY_SOUND_EMIT_RATE
		}
	}
	if (!IsValidEntity(scope.flame_particle))
	{
		scope.flame_particle = SpawnEntityFromTable("info_particle_system", {
			targetname = "Sentry_flame"
			effect_name = "sentry_flamethrower"
		})
		scope.flame_particle.SetAbsOrigin(vecEyePos)
		scope.flame_particle.SetOwner(self)
		scope.flame_particle.SetContextThink("FuckYourFlame", FlameParticleThink, 0)
	}
	scope.flame_particle.SetAbsAngles(QAngle(flPitch * RAD2DEG, flYaw * RAD2DEG, 0))
	if (m_iShells == 0)
		scope.flame_particle.AcceptInput("Stop", "", null, null)
	else if (IsFiring)
		scope.flame_particle.AcceptInput("Start", "", null, null)
	else 
		scope.flame_particle.AcceptInput("Stop", "", null, null)
	return 0.015
}