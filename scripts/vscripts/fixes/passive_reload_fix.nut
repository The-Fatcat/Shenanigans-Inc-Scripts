

if(!("IsValidPlayer" in getroottable())) {
	/** 
	 * @param {CTFPlayer} entity
	 * @returns {bool}
	 */
	function IsValidPlayer(entity)
		return (entity && "IsValid" in entity && entity.IsValid()) && entity.IsPlayer()
}

function CTFWeaponBase::GetReloadTime() {
	/** @type {CTFPlayer|null} */
	local owner = GetOwner()
	if(!owner)
		return 1.0
	local time = GetClassname() in PassiveReloadTimes ? PassiveReloadTimes[GetClassname()] : 1.0
	local mult = 1.0
	mult *= GetAttribute("Reload time increased", 1.0)
	mult *= GetAttribute("Reload time decreased", 1.0)
	mult *= GetAttribute("reload time increased hidden", 1.0)
	mult *= GetAttribute("faster reload rate", 1.0)
	mult *= GetAttribute("halloween reload time decreased", 1.0)
	if(GetPropInt(owner, "m_Shared.m_nNumHealers") != 0)
		mult *= GetAttribute("reload time decreased while healed", 1.0)
	
	return time * mult
}

// only weapons that actually can "reload"
::PassiveReloadTimes <- {
	// primary's
	"tf_weapon_scattergun"         		: 0.5
	"tf_weapon_rocketlauncher"     		: 0.8
	"tf_weapon_shotgun"            		: 0.5
	"tf_weapon_shotgun_soldier"         : 0.5
	"tf_weapon_shotgun_pyro"         	: 0.5
	"tf_weapon_shotgun_hwg"         	: 0.5
	"tf_weapon_shotgun_primary"         : 0.5
	"tf_weapon_grenadelauncher"    		: 0.6
	"tf_weapon_syringegun_medic"   		: 1.2
	"tf_weapon_handgun_scout_primary"   : 1.5
	"tf_weapon_shotgun_building_rescue" : 0.5
	"tf_weapon_crossbow" 				: 1.5

	// tf2c primary's
	"tf2c_weapon_nailgun"          		: 1.15
	"tf2c_weapon_cyclops"          		: 1.25
	"tf2c_weapon_hunting_revolver"  	: 1.55

	// secondary's
	"tf_weapon_pistol" 					: 1.0
	"tf_weapon_pistol_scout" 			: 1.0
	"tf_weapon_revolver" 				: 1.133
	"tf_weapon_pipebomblauncher" 		: 0.67 // fuck off

	// tf2c secondary's
	"tf2c_weapon_coilgun" 				: 1.5
	"tf2c_weapon_tranq" 				: 1.9
}

/** 
 * @param {CTFWeaponBase} self
 */
function PassiveReloadThink(self) {
	if(!IsValidEntity(self))
		return -1
	local owner = self.GetOwner()
	if(!IsValidPlayer(owner))
		return -1

	local scope = self.GetScriptScope()
	if(!("LastPassiveReload" in scope))
		scope.LastPassiveReload <- 0
	
	if(owner.GetActiveWeapon() == self) {
		scope.LastPassiveReload = Time() + self.GetReloadTime()
		return 0.1
	}

	// ClientPrint(owner, 4, "Time until Passive Reload: "+(scope.LastPassiveReload - Time()))

	if(self.Clip1() >= self.GetMaxClip1())
		return 0.1

	if(Time() <= scope.LastPassiveReload)
		return 0.015

	local reserve = owner.GetAmmoCount(self.GetPrimaryAmmoType())
	if(reserve == 0)
		return 0.1

	local attrib = self.GetAttribute("passive reload holstered", 0)

	if(attrib == 0)
		return
	
	scope.LastPassiveReload = Time() + (self.GetReloadTime() * attrib)

	local clip = self.Clip1()
	local max_clip = self.GetMaxClip1()

	if(clip < max_clip) {
		local ammo_used = 0
		if(self.ReloadsSingly()) {
			local refill = min(max(1 + self.GetAttribute("mod ammo per reload", 0), 1), reserve)
			if(clip + refill > max_clip)
				refill += max_clip - (clip + refill)
			ammo_used = refill
			self.SetClip1(clip + refill)
		}
		else {
			ammo_used = min(max_clip - clip, reserve)
			self.SetClip1(clip + ammo_used)
		}
		self.SetClip1(min(self.Clip1(), max_clip))

		// printf("Removed %d ammo\n", ammo_used)
		owner.RemoveAmmo(ammo_used, self.GetPrimaryAmmoType())
	}
	
	return 0.015
}

::PassiveReloadFix <- {
	function OnGameEvent_post_inventory_application(params) {
		local player = GetPlayerFromUserID(params.userid)

		if(!IsValidPlayer(player))
			return

		local weapons = {}
		player.GetAllWeapons(weapons)
		weapons = weapons.values()

		foreach (weapon in weapons) {
			weapon.ValidateScriptScope()
			if(weapon.GetAttribute("passive reload holstered", 0) && weapon.GetClassname() != "tf_weapon_crossbow")
			{
				if(!(weapon.GetClassname() in PassiveReloadTimes))
					continue
				weapon.SetContextThink("PassiveReloadThink", PassiveReloadThink, 0)
			}
		}
	}
}
__CollectGameEventCallbacks(PassiveReloadFix)