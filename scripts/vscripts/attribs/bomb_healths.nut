Entities.EnableEntityListening()

::DEBUG_BOMB_HEALTH <- false
function DebugBombHealthPrint(p) {
	if(!DEBUG_BOMB_HEALTH)
		return
	printl(p)
}


function MirvHealth(self) {
	/**@type {CTFWeaponBase} */
	local weapon = NetProps.GetPropEntity(self, "m_hLauncher")
	if(!IsValidEntity(weapon))
		return
	local health = weapon.GetAttribute("mirv health", 0)
	if(health > 0)
		self.SetHealth(health)
	DebugBombHealthPrint(self + " : " + self.GetHealth())
}
function StickyHealth(self) {
	/**@type {CTFWeaponBase} */
	local weapon = self.GetLauncher()
	if(!IsValidEntity(weapon))
		return
	local health = weapon.GetAttribute("sticky health", 0)
	if(health > 0)
		self.SetHealth(health)
	DebugBombHealthPrint(self + " : " + self.GetHealth())
}

function OnBombProjectileSpawned(entity) {
	if(entity.GetClassname() == "tf_projectile_pipe_remote")
		entity.SetContextThink("StickyHealth", StickyHealth, 0.1)
	else if(entity.GetClassname() == "tf_weapon_grenade_mirv_projectile")
		entity.SetContextThink("MirvHealth", MirvHealth, 0.1)
		
}
Hooks.Add(this, "OnEntitySpawned", OnBombProjectileSpawned, "sticky-and-mirv-health")


::MirvAndStickyHealthEvents <- {
	function OnScriptHook_OnTakeDamage(params) {
		/** @type {CBaseAnimating} */
		local victim = params.const_entity
		/** @type {CTFWeaponBase} */
		local weapon = params.weapon

		if(victim.GetClassname() == "tf_weapon_grenade_mirv_projectile" && IsValidEntity(weapon) && weapon.GetClassname() == "tf_weapon_wrench") {
			DebugBombHealthPrint("Pre-health: "+victim.GetHealth())
			victim.SetHealth(victim.GetHealth() - params.damage)
			DebugBombHealthPrint("Post-health: "+victim.GetHealth())
			DispatchParticleEffect("arm_detonate_sparks", victim.GetCenter(), victim.GetAbsAngles().Forward(), victim)
			if(victim.GetHealth() > 0) {
				params.early_out <- true
			}
			return
		}

		if(victim.GetClassname() == "tf_projectile_pipe_remote" && (victim.GetThrower() != params.attacker && victim.GetLauncher().GetOwner() == victim.GetThrower())) {
			DebugBombHealthPrint("Pre-health: "+victim.GetHealth())
			victim.SetHealth(victim.GetHealth() - params.damage)
			DebugBombHealthPrint("Post-health: "+victim.GetHealth())
			DispatchParticleEffect("arm_detonate_sparks", victim.GetCenter(), (victim.GetAbsAngles()-QAngle(90)).Forward(), victim)
			if(victim.GetHealth() > 0) {
				params.early_out <- true
				return
			}
		}
	}
}
__CollectGameEventCallbacks(MirvAndStickyHealthEvents)