function DelayedShieldCheck(self) {
    if(!IsValidEntity(self))
        return
    self.RemoveCustomAttribute("_shield move speed mult")

    /** @type {[CEconEntity]} */
    local wearables = self.GetSlotWearables(false, false) 
    if(wearables.len() == 0)
        return
    // PrintArray(wearables)

    local shield = null
    foreach (wearable in wearables) {
        if(wearable.GetAttribute("is a shield", 0)/*  || wearable.GetClassname() == "tf_wearable_demoshield" */) {
            shield = wearable
            break
        }
    }

    if(!shield)
        return
    // printl(shield)

    local value = self.GetAttributesFromWearables("move speed bonus shield required", 1.0, true) 
    // printl(value)
    self.AddCustomAttribute("_shield move speed mult", value, -1)
}

::ShieldSpeedFixEvents <- {
    function OnGameEvent_post_inventory_application(params) {
        local player = GetPlayerFromUserID(params.userid)
        player.SetContextThink("DelayedShieldCheck", DelayedShieldCheck, 0.1)
    }
}
__CollectGameEventCallbacks(ShieldSpeedFixEvents)