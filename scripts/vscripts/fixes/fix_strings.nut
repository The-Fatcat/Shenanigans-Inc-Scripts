Entities.EnableEntityListening()

/** 
 * @param {CBaseEntity} entity
 */
local function EnablePurgeEntString(entity) {
    local name = entity.GetClassname()
    local function starts(i) return startswith(name, i)
    // local function equals(i) return name == i
    // catches all entitys of type
    // tf2 projectiles
    // tf2c projectiles
    // tf2 weapons and wearables
    // tf2c weapons
    // instanced_scripted_scene's
    // lights
    if(starts("tf_proj") || starts("tf2c_proj") || starts("tf_wea") || starts("tf2c_weap") || starts("instanced") || starts("light") || starts("info_particle"))
        entity.SetContextThink("StringFucker", PurgeMyStringsFucker, 0)
}

function PurgeMyStringsFucker(s)  {
    SetPropBool(s, "m_bForcePurgeFixedupStrings", true)
}
    

Hooks.Add(this, "OnEntitySpawned", EnablePurgeEntString, "PurgeTheFuckingStrings")