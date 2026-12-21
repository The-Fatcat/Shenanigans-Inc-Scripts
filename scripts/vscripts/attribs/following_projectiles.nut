Entities.EnableEntityListening()

::Projectiles <- {}
::HomingDots <- array(MaxClients().tointeger()+1)

::PrecachedSounds <- [
	"weapons/radar_on.wav"
]

PrecacheSound("weapons/radar_on.wav")

function OnProjectileSpawned(entity) {
	if(!startswith(entity.GetClassname(), "tf_proj") && !startswith(entity.GetClassname(), "tf2c_proj"))
		return

	Projectiles[entity.entindex()] <- entity

	entity.ValidateScriptScope()
	entity.GetScriptScope().SpawnTime <- Time()

	entity.AddEFlags(EFL_DONTBLOCKLOS)
}
Hooks.Add(this, "OnEntitySpawned", OnProjectileSpawned, "projectile_spawn")

function OnProjectileDestroyed(entity) {
	if(!startswith(entity.GetClassname(), "tf_proje") && !startswith(entity.GetClassname(), "tf2c_proje"))
		return

	if(entity.entindex() in Projectiles)
		delete Projectiles[entity.entindex()]
}
Hooks.Add(this, "OnEntityDeleted", OnProjectileDestroyed, "projectile_destroy")

function GetAvailiableDot(player) {
	local id = player.entindex() - 1

	if(id < 0 || id >= HomingDots.len())
		return null

	local dot = HomingDots[id]
	if(IsValidEntity(dot)) {
		if(player.GetTeam() == TF_TEAM_RED)
			dot.SetRenderColorVector(Vector(255, 50, 50))
		else if(player.GetTeam() == TF_TEAM_BLUE)
			dot.SetRenderColorVector(Vector(50, 150, 255))
		return dot
	}
	dot = CreateByClassname("env_sprite")

	if(player.GetTeam() == TF_TEAM_RED)
		dot.SetRenderColorVector(Vector(255, 50, 50))
	else if(player.GetTeam() == TF_TEAM_BLUE)
		dot.SetRenderColorVector(Vector(50, 150, 255))

	dot.KeyValueFromString("model", "materials/sprites/glow01.vmt")
    dot.KeyValueFromInt("rendermode", 9)
    dot.KeyValueFromInt("renderamt", 255)
    dot.KeyValueFromFloat("scale", 0.15)

	dot.DispatchSpawn()
	dot.AcceptInput("HideSprite", "", null, null)

	HomingDots[id] = dot
	return dot
}

/** 
 * @returns {[CBaseAnimating]}
 */
function CTFPlayer::GetShotProjectiles() {
	local projectiles = []
	local toremove = []
	foreach (idx, projectile in Projectiles) {
		if(!IsValidEntity(projectile)) {
			toremove.append(idx)
			continue
		}
		if(projectile.GetOwner() == this)
			projectiles.append(projectile)
		else if("GetThrower" in projectile && projectile.GetThrower() == this)
			projectiles.append(projectile)
	}

	foreach (id in toremove) {
		delete Projectiles[id]
	}

	return projectiles
}

/** 
 * @param {CTFPlayer} self
 */
function HomingProjectileThink(self) {

	if(!IsValidEntity(self))
		return -1

	local weapon = self.GetActiveWeapon()

	if(!IsValidEntity(weapon))
		return 0.2


	local scope = self.GetScriptScope()
	local AllHoming = scope.AllHoming

	/** 
	 * @type {function}
	 * @param {string} attrib
	 * @param {float|string} def
	 * @returns {float|string}
	 */
	local function getattib(attrib, def) {
		local str = type(def) == "string"
		if(AllHoming)
		{
			if(str)	return self.GetWearableStringAttributeValue(attrib, def)
			else	return self.GetWearableAttributeValue(attrib, def)
		}
		else
		{
			if(str) return weapon.GetAttributeString(attrib, def)
			else 	return weapon.GetAttribute(attrib, def)
		}
	}

	local HasHoming = (weapon.GetAttribute("projectiles follow crosshair", 0) != 0) || scope.AllHoming
	local HasSound = getattib("projectiles follow crosshair no sound", 0) != 1
	// local UnlockSound = getattib("projectiles follow crosshair unlock sound", "Building_Sentrygun.Empty")
	local UnlockSound = getattib("projectiles follow crosshair unlock sound", "misc/null.wav") // so weapons dont do it still
	local LockSound = getattib("projectiles follow crosshair lock sound", "weapons/radar_on.wav")
	if(PrecachedSounds.find(UnlockSound) == null) {
		PrecacheSound(UnlockSound)
		PrecacheScriptSound(UnlockSound)
		PrecachedSounds.append(UnlockSound)
	}
	if(PrecachedSounds.find(LockSound) == null) {
		PrecacheSound(LockSound)
		PrecacheScriptSound(LockSound)
		PrecachedSounds.append(LockSound)
	}
	local HomingClassnames = DecodeAttribProjTypeString(getattib("allowed crosshair homing projectiles", "2"))
	local DisableDot = getattib("projectiles follow crosshair no dot", 0) != 0

	/** 
	 * @param {CBaseAnimating} entity
	 * @returns {bool}
	 */
	local function ShouldHomeIn(entity) {
		entity.ValidateScriptScope()
		if(!("PROJ_TYPE" in entity.GetScriptScope())) {
			entity.GetScriptScope().PROJ_TYPE <- ProjectileToType(entity)
			entity.GetScriptScope().PROJ_PHYS <- DoesProjectileHavePhysics(entity.GetScriptScope().PROJ_TYPE)
		}
			
		return HomingClassnames.find(entity.GetScriptScope().PROJ_TYPE) != null
	}

	/** 
	 * @param {CBaseAnimating} entity
	 * @returns {bool}
	 */
	local function ProjHasPhys(entity) {
		return entity.GetScriptScope().PROJ_PHYS
	}

	local dot = GetAvailiableDot(self)

	local trace = self.GetEyeTrace({mask = MASK_BLOCKLOS_AND_NPCS}, "HomingProjectile")
	dot.SetAbsOrigin(trace.endpos)

	if(!HasHoming) {
		if(IsValidEntity(dot))
			dot.AcceptInput("HideSprite", "", null, null)
		if(scope.LastCheckedHoming == true && HasSound)
		{
			EmitSoundEx({
				sound_name = UnlockSound
				entity = self
				channel = 1
				filter_type = 4
			})
			scope.LastCheckedHoming = false
		}
		return 0.2
	}

	if(!DisableDot && IsValidEntity(dot))
		dot.AcceptInput("ShowSprite", "", null, null)
	
	
	/** @type {[CBaseAnimating]} */
	local projectiles = self.GetShotProjectiles()
	local canhomes = 0
	foreach (proj in projectiles) {
		if(ShouldHomeIn(proj))
			canhomes++
	}

	// PrintArray(projectiles)

	if(projectiles.len() == 0 || canhomes == 0) {
		if(scope.LastCheckedHoming == true && HasSound)
		{
			EmitSoundEx({
				sound_name = UnlockSound
				entity = self
				channel = 1
				filter_type = 4
			})
			scope.LastCheckedHoming = false
		}
		if(IsValidEntity(dot))
			dot.AcceptInput("HideSprite", "", null, null)
		return 0.1
	}

	if(scope.LastCheckedHoming == false && HasSound) {
		EmitSoundEx({
			sound_name = LockSound
			entity = self
			channel = 1
			filter_type = 4
		})
	}
	scope.LastCheckedHoming = true

	local MinAngle 		= getattib("projectiles follow crosshair min angle", 9.0) / 180
	local MinSpeed 		= getattib("projectiles follow crosshair min speed", 100.0)
	local MaxSpeed 		= getattib("projectiles follow crosshair max speed", 10000.0)
	local MaxAngle 		= getattib("projectiles follow crosshair max angle", 45.0) / 180
	local MaxTurnAngle 	= getattib("projectiles follow crosshair max turn angle", 181) / 180
	// local MaxTurnAngleSpeed 	= getattib("projectiles follow crosshair max turn angle speed", 0)
	local StartTime 	= Time() - getattib("projectiles follow crosshair start time", 0.1)
	// ClientPrint(self, 4, ""+MinAngle+"\n"+MinSpeed+"\n"+MaxAngle)

	foreach (projectile in projectiles) {

		if(projectile.GetScriptScope().SpawnTime > StartTime)
			continue

		if(!ShouldHomeIn(projectile))
			continue

		local isphysics = ProjHasPhys(projectile)
		/** @type {CBaseEntity|null} */ // not really base ent
		local physics = isphysics ? projectile.GetPhysicsObject() : null

		local posdiff = trace.endpos - projectile.GetOrigin()
		posdiff.Norm()

		local proj_speed = projectile.GetAbsVelocity().Length()
		if(isphysics && physics) {
			proj_speed = GetPhysVelocity(physics).Length()
		}

		// local new_forward = VectorAngles(posdiff).Forward()
		local new_forward = posdiff
		local proj_forward = projectile.GetForwardVector()
		if(isphysics && physics) {
			proj_forward = GetPhysVelocity(physics)
			if(proj_forward.LengthSqr() > 0.0001)
				proj_forward.Norm()
		}
		/** @type {Vector} */
		local forward_diff = (new_forward - proj_forward) / 2 // length is now 0 - 1
		local diff_len = forward_diff.Length()
		local is_toofar = diff_len > MaxTurnAngle

		if(is_toofar) {
			// if(MaxTurnAngleSpeed == 0)
				continue
		}
		// local msg = "" + forward_diff.Length() 

		// MATH
		// so if diff_len == 1, then its pointing somewhere 180 degrees not towards cursor
		// if it equals 0.5 then 90 degrees???
		// idk this logic is pure math
		// i really could just multiply these values by 180 to make it into
		// degrees from cursor (MAXIMUM angle will always me 180)
		// so a DIFF of 1.0 (180.0) means you are fully pointing away

		// printl(" ")

		// printl("DIFF LENGTH: " + diff_len)
		// printl("Old DIFF: " + forward_diff.ToKVString())

		// printl(" ")

		if (diff_len > 0.0001 && diff_len < MinAngle) { // make it so weak is not so weak
			forward_diff *= 1 / diff_len
			forward_diff *= MinAngle
		}
		else if(diff_len > MaxAngle) { // clamp max turn degrees, 180 * value, so 0.2777 is 50 degrres maximum???
			forward_diff *= 1 / diff_len
			// printl(forward_diff.ToKVString())
			forward_diff *= MaxAngle
			// printl(forward_diff.ToKVString())
		}

		// printl(" ")

		// printl("New DIFF: " + forward_diff.ToKVString())
		// printl("New DIFF LENGTH: " + forward_diff.Length())

		// printl(" ")

		// ClientPrint(self, 4, msg + "\n" + diff_len)
		local forward = proj_forward + (forward_diff)
		// ClientPrint(null, 4, "Forward: "+forward.ToKVString())
		/** @type {Vector} */
		local velocity = (forward * max(proj_speed, MinSpeed)).clamp(-MaxSpeed, MaxSpeed)

		// ClientPrint(null, 4, "Speed: "+velocity.Length())

		// if(is_toofar) {
		// 	velocity.clamp(-MaxTurnAngleSpeed, MaxTurnAngleSpeed)
		// }

		if(isphysics && physics) {
			SetPhysVelocity(physics, velocity, velocity)
		}
		else {
			projectile.SetForwardVector(forward)
			projectile.SetAbsVelocity(velocity)
		}
	}

	return 0.05
}

::HomingProjectileEvents <- {
	function OnGameEvent_post_inventory_application(params) {
		local player = GetPlayerFromUserID(params.userid)

		local dot = GetAvailiableDot(player)
		if(IsValidEntity(dot))
			dot.AcceptInput("HideSprite", "", null, null)

		player.ValidateScriptScope()
		player.GetScriptScope().LastCheckedHoming <- false
		player.GetScriptScope().AllHoming <- player.GetWearableAttributeValue("projectiles always follow crosshair", 0) != 0
		// player.GetScriptScope().AllWeapHoming <- player.GetWeaponAttributeValue("projectiles always follow crosshair", 0) != 0 // TODO: work!

		if(player.WeaponsHaveAttribute("projectiles follow crosshair", 0) || player.GetScriptScope().AllHoming)
			player.SetContextThink("homing projectiles", HomingProjectileThink, 0)
		else
			player.SetContextThink("homing projectiles", null, 0)
	}
}

__CollectGameEventCallbacks(HomingProjectileEvents)