Entities.EnableEntityListening()

/** 
 * @param {CBaseAnimating} self
 */
function SpeedFixInit(self) {
    local vel = GetPropVector(self, "m_vInitialVelocity")
    SetPropVector(self, "m_vInitialVelocity", Vector(clamp(vel.x, 3000, -3000), clamp(vel.y, 3000, -3000), clamp(vel.z, 3000, -3000)))
}

/** 
 * @param {CBaseEntity} entity
 */
function OnProjectileSpawned(entity) {
    if(!(startswith(entity.GetClassname(), "tf_proj") || startswith(entity.GetClassname(), "tf2c_proj")))
        return
    entity.SetContextThink("SpeedFixInit", SpeedFixInit, 0)
}
Hooks.Add(this, "OnEntitySpawned", OnProjectileSpawned, "SpeedFix")