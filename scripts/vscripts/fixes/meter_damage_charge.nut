

/**
 * @returns {float}
 */
function CTFWeaponBase::GetChargeTime()
	return GetPropFloat(this, "LocalActiveTFWeaponData.m_flEffectBarRegenTime")
/**
 * @param {float} time
 */
function CTFWeaponBase::SetChargeTime( time )
	SetPropFloat(this, "LocalActiveTFWeaponData.m_flEffectBarRegenTime", time)

/**
 * @returns {float}
 */
function CTFWeaponBase::GetDefaultChargeTime()
{
	switch (GetClassname().slice(10))
	{
	case "bat" :
		return 10.0
	case "jar":
	case "jar_milk":
		return 20.1 // i dont fucking know why its 20.1
	case "lunchbox":
		return 30.0
	case "jar_gas":
		return 60.0
	case "cleaver":
		return 5.1
	case "grenade_mirv":
		return 8.0
	default:
		return -1.0
	}
}

function CTFWeaponBase::GetTotalChargeTime() {
    return GetDefaultChargeTime() * GetAttribute("effect bar recharge rate increased", 1)
}

::MeterDamageCharge <- {
    function OnGameEvent_player_hurt(params) {
        if(!("weaponid" in params))
            return
        if(params.weaponid == 29) // ignore the mirv
            return
        // local victim = GetPlayerFromUserID(params.userid)
        local attacker = GetPlayerFromUserID(params.attacker)

        if(!IsValidPlayer(attacker))
            return

        local weapons = {}
        attacker.GetAllWeapons(weapons)
        weapons = weapons.values()

        foreach (weapon in weapons) {
            if(weapon.getclass() != CTFWeaponBase)
                continue // maybe?
            if(weapon.GetClassname().slice(10) == "jar_gas")
                continue
            if(weapon.GetDefaultChargeTime() == -1)
                continue
            if(weapon.GetChargeTime() == 0)
                continue
            if(!(weapon.GetAttribute("item_meter_charge_type", 0).tointeger() & 2))
                continue

            local percent_charged =  1 - ((weapon.GetChargeTime() - Time()) / weapon.GetTotalChargeTime())
            if(percent_charged >= 0.999)
                continue
            
            local damage_needed = weapon.GetAttribute("item_meter_damage_for_full_charge", 0)
            if(damage_needed == 0)
                continue
            weapon.SetChargeTime(weapon.GetChargeTime() - (weapon.GetTotalChargeTime() * clamp(params.damageamount.tofloat() / damage_needed, 0.0, 1.0)))
        }
    }
    function OnGameEvent_post_inventory_application(params) {
        local player = GetPlayerFromUserID(params.userid)

        local weapons = {}
        player.GetAllWeapons(weapons)
        weapons = weapons.values()

        foreach (weapon in weapons) {
            if (weapon.GetAttribute("item_meter_starts_empty", 0)) {
                local function StartEmpty(self) {
                    SetPropIntArray(self.GetOwner(), "m_iAmmo", 0, 4) // TF_AMMO_GRENADES1
                    self.SetChargeTime(Time() + self.GetTotalChargeTime())
                }
                weapon.SetContextThink("StartEmpty", StartEmpty, 0)
            }
        }
    }
}
__CollectGameEventCallbacks(MeterDamageCharge)