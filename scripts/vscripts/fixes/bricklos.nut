Entities.EnableEntityListening()

/** 
 * @param {CBaseEntity} entity
 */
function OnBrickSpawned(entity) {
    if(entity.GetClassname() != "tf2c_projectile_brick")
        return
        // EFL_DONTBLOCKLOS // 33554432
    entity.AddEFlags(EFL_DONTBLOCKLOS)
}

Hooks.Add(this, "OnEntitySpawned", OnBrickSpawned, "BrickLOS")