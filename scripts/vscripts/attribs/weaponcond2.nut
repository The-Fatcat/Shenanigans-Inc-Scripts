
::WeaponCondEvents <- {
	function OnGameEvent_player_spawn(params) {
		local player = GetPlayerFromUserID(params.userid)

		local weapons = player.GetWeapons().extend(player.GetSlotWearables())

		foreach (weapon in weapons) {
			local spawn = weapon.GetAttributeString("add cond from spawn", "")

			if(spawn != "") {
				local conddata = DecodeAttribCondString(spawn)
				foreach (cond, dur in conddata) {
					player.AddCondEx(cond, dur, weapon)
				} 
			}
		}
	}
	function OnGameEvent_post_inventory_application(params) {
		local player = GetPlayerFromUserID(params.userid)

		/** @type {[CEconEntity]} */
		local weapons = player.GetWeapons().extend(player.GetSlotWearables())

		foreach (weapon in weapons) {
			local wearer = weapon.GetAttribute("add cond while wearer", 0).tointeger()
			local active = weapon.GetAttribute("add cond while active", 0).tointeger()
			local nactive = weapon.GetAttribute("add cond while not active", 0).tointeger()
			local resupply = weapon.GetAttributeString("add cond from resupply", "")

			if(resupply != "") {
				local conddata = DecodeAttribCondString(resupply)
				foreach (cond, dur in conddata) {
					player.AddCondEx(cond, dur, weapon)
				} 
			}

			if(!wearer && !active && !nactive)
				continue

			local function WeaponCondThink(self) {
				if(!self || !self.IsValid())
					return
				/** @type {CTFPlayer} */
				local owner = self.GetOwner()
				if(!owner || !owner.IsValid())
					return
				if(wearer)
					owner.AddCondEx(wearer, 0.2, self)
				
				if(owner.GetActiveWeapon() == self) {
					if(active)
						owner.AddCondEx(active, 0.2, self)
				}
				else {
					if(nactive)
						owner.AddCondEx(nactive, 0.2, self)
				}

				return 0.1
			}
			weapon.SetContextThink("WeaponCondThink", WeaponCondThink, 0)
		}
	}
}
__CollectGameEventCallbacks(WeaponCondEvents)