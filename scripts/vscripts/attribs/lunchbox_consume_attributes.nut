/** 
 * @param {CTFPlayer} owner
 * @var {CTFWeaponBase} self
 */
function OnPlayerEat(owner) {
	FireScriptEvent("OnPlayerEat", {
		player = owner
		lunchbox = self
	})
	local flIgniteOnEat = self.GetAttribute( "mod ignite on eat", 0 )
	if ( flIgniteOnEat )
		owner.IgnitePlayerEx( flIgniteOnEat )
}

/**
 * @param {CBaseEntity} entity
 */
function LunchboxSpawn(entity)
{
	if ( entity.GetClassname() != "tf_weapon_lunchbox" && entity.GetClassname() != "tf_weapon_lunchbox_drink" )
		return;
	
	Hooks.Add( entity.GetOrCreatePrivateScriptScope(), "ApplyBiteEffects", OnPlayerEat, "OnPlayerEat" );
}

Hooks.Add( this, "OnEntitySpawned", LunchboxSpawn, "LunchboxSpawn" );

::LunchboxEvents <- {
	function OnScriptEvent_OnPlayerEat(params) {
		local player = params.player
		local lunchbox = params.lunchbox

		local attribdata = DecodeAttribAttributeString(lunchbox.GetAttributeString("apply attributes on consume", ""))
		foreach (attribute, data in attribdata) {
			player.AddCustomAttribute(attribute, data[0].tofloat(), data[1])
		}
		local conddata = DecodeAttribCondString(lunchbox.GetAttributeString("apply conds on consume", ""))
		foreach (cond, duration in conddata) {
			player.AddCondEx(cond, duration, lunchbox)
		}
	}
}
__CollectGameEventCallbacks(LunchboxEvents)