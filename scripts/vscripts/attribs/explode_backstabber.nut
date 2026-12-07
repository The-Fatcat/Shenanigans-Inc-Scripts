

::ExplodeBackstabberEvents <- {
    function OnScriptHook_OnTakeDamage(params) {
        /** @type {CTFPlayer} */
		local victim = params.const_entity
		/** @type {CTFPlayer|null} */
		local attacker = params.attacker

        if(!victim.IsPlayer() || !attacker || !attacker.IsPlayer())
            return

        if(params.damage_custom == TF_DMG_CUSTOM_BACKSTAB) {
            if(victim.WeaponsHaveAttribute("explode when backstabbed", 0)) {
                local is_weapon = victim.GetWeaponAttributeValue("explode when backstabbed", 0) != 0
                local damage = 100
                if(is_weapon)
                    damage = victim.GetWeaponAttributeValue("explode when backstabbed", 0)
                else
                    damage = victim.GetWearableAttributeValue("explode when backstabbed", 0)
                local weapon = victim.FindWearableOrWeaponByAttributeValue("explode when backstabbed", 0, damage)
                local no_wep = (weapon && weapon.GetAttribute("explode when backstabbed no wep", 0) != 0)
                local data = {
                    origin = victim.GetCenter()
                    weapon = weapon
                    delay = 0.1
                    icon = "backstab explosion"
                }
                if(no_wep)
                    data["no_weapon"] <- true
                CreateExplosion(ExplosionData(victim, damage, data))
            }
        }
    }
}
__CollectGameEventCallbacks(ExplodeBackstabberEvents)