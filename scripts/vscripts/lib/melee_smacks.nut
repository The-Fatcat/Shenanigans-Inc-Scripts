/** 
 * @param {CTFWeaponBase} self
 */
function MeleeSmackCheck(self = null)
{
	if(!IsValidEntity(self))
		return 1
	/** @type {CTFPlayer} */
	local owner = self.GetOwner()
	if(!IsValidPlayer(owner))
		return 1

	if(owner.GetActiveWeapon() != self)
	{
		SetPropInt(owner, "m_Shared.m_iNextMeleeCrit", -2)
		return 0.1
	}

	// When the actual weapon hit
	if(GetPropInt(owner, "m_Shared.m_iNextMeleeCrit") != -2)
	{
		// ClientPrint(owner, 3, "\x03"+Time() + ": \x01Melee Smack Event: \x079090ff" + GetPropInt(owner, "m_Shared.m_iNextMeleeCrit"))
		FireScriptEvent("melee_smack", {player = owner})
		SetPropInt(owner, "m_Shared.m_iNextMeleeCrit", -2)
	}
	return 0.01
}

/** 
 * @type {function}
 * @param {CTFPlayer} player
 */
function ApplyMeleeSmackCheck(player) {
	local melee = player.GetWeaponBySlot(SLOT_MELEE)
	if(!IsValidEntity(melee))
		return

	SetPropInt(player, "m_Shared.m_iNextMeleeCrit", -2)
	melee.SetContextThink("MeleeSmackCheck", MeleeSmackCheck, 0.1)
}

::MeleeSmackEvent <- {
	function OnGameEvent_player_spawn(params) {
		ApplyMeleeSmackCheck(GetPlayerFromUserID(params.userid))
	}
	function OnGameEvent_post_inventory_application(params) {
		ApplyMeleeSmackCheck(GetPlayerFromUserID(params.userid))
	}
	function OnScriptEvent_melee_smack(params) {} // need empty collect to make it shut up about no callbacks
}
__CollectGameEventCallbacks(MeleeSmackEvent)