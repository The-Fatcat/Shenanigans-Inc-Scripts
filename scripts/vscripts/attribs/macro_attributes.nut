Entities.EnableEntityListening()

function OnCustomBaseballSpawned(entity) {
	if(entity.GetClassname() != "tf_projectile_ball_attributed")
		return
	entity.SetContextThink("delayed balls", DelayedCustomSpawn, 0)
}
Hooks.Add(this, "OnEntitySpawned", OnCustomBaseballSpawned, "custom_ball_spawn")

function DelayedCustomSpawn(self) {
	local weapon = GetPropEntity(self, "m_hLauncher")
	if("LastBallShot" in weapon.GetScriptScope())
		weapon.GetScriptScope().LastBallShot = Time()
}

PrecacheScriptSound("MVM.GiantHeavyStep")


/** 
 * @param {CTFPlayer} self
 */
function DisableButtonThink(self) {
	self.EnableButtons(self.GetButtonDisabled())
	local disabled_buttons = self.GetScriptScope().MacroAttribsData.BaseDisabledButtons
	if(self.GetActiveWeapon())
		disabled_buttons = disabled_buttons | self.GetActiveWeapon().GetAttribute("disable buttons", 0).tointeger()

	if(disabled_buttons & 2048 && self.InCond(TF_COND_STEALTHED))
		disabled_buttons -= 2048

	// ClientPrint(self, 4, "Disabled Buttons: "+disabled_buttons+"\nBaseValue: "+self.GetScriptScope().MacroAttribsData.BaseDisabledButtons)

	self.DisableButtons(disabled_buttons)

	return 0.15
}


/** 
 * @param {CTFPlayer} self
 */
function SentryIgnoreActive(self) {
	local should_ignore = self.GetScriptScope().MacroAttribsData.BaseIgnoredBySentry 

	local active = self.GetActiveWeapon()

	if(active && active.GetAttribute("ignored by sentrys while active", 0))
		should_ignore = true

	if(should_ignore)
		self.AddFlag(FL_NOTARGET)
	else
		self.RemoveFlag(FL_NOTARGET)
	return 0.25
}

/** 
 * @param {CTFPlayer} self
 */
function StuffOnTaunt(self) {
	local scope = self.GetScriptScope()
	local data = scope.MacroAttribsData
	if(!("HasGotTauntAttribs" in data))
		data.HasGotTauntAttribs <- false

	if(!self.InCond(TF_COND_TAUNTING)) {
		data.HasGotTauntAttribs = false
		return 0.1
	}

	if(data.HasGotTauntAttribs == false) {
		ApplyStuffOnTaunt(self)
			
		data.HasGotTauntAttribs = true
		return 0.25
	}
	
	return 0.1
}

/** 
 * @param {CTFPlayer} self
 */
function OutlineWhileActive(self) {
	if(!self.IsAlive())
		return 

	local active = self.GetActiveWeapon()
	
	if(!active)
		return 0.1
	
	local data = self.GetScriptScope().MacroAttribsData

	if(!IsValidEntity(data.GlowEntity)) {
		data.GlowEntity = CreateByClassname("tf_glow")
		data.GlowEntity.KeyValueFromString("GlowColor", self.GetTeam() == TF_TEAM_RED ? "255 0 0 255" : "0 0 255 255")
		data.GlowEntity.KeyValueFromString("targetname", "glow_on_active")
		SetPropEntity(data.GlowEntity, "m_hTarget", self)
	}


	if(active.GetAttribute("outline while active", 0) == 0) {
		if(IsValidEntity(data.GlowEntity))
			data.GlowEntity.AcceptInput("Disable", "", null, null)
		return 0.25
	}

	if(IsValidEntity(data.GlowEntity))
		data.GlowEntity.AcceptInput("Enable", "", null, null)
	
	return 0.25
}

/** 
 * @param {CTFPlayer} self
 */
function ExplodeOnTaunt(self) {
	if(!self.IsAlive())
		return

	if(self.GetButtons() & IN_ATTACK2) {
		self.HandleTauntCommand(0)
		self.AddCondEx(TF_COND_TAUNTING, -1, self)
	}

	if(!self.InCond(TF_COND_TAUNTING))
		return 0.05

	local data = self.GetScriptScope().MacroAttribsData
	if(!("DoingBusterTaunt" in data))
		data.DoingBusterTaunt <- false

	if(data.DoingBusterTaunt == true)
		return

	ApplyStuffOnTaunt(self)

	data.DoingBusterTaunt = true
	self.SetContextThink("Sentry-buster Explodes", SentryBusterExplode, 2.0)
	EmitSoundEx({
		sound_name = "MVM.SentryBusterSpin"
		entity = self
	})
}

/** 
 * @param {CTFPlayer} self
 */
function SentryBusterExplode(self) {
	local scope = self.GetScriptScope()
	if(!("DoingBusterTaunt" in scope.MacroAttribsData))
		scope.MacroAttribsData.DoingBusterTaunt <- false

	scope.MacroAttribsData.DoingBusterTaunt = false
	if(!self.IsAlive())
		return

	// if(!self.InCond(TF_COND_TAUNTING))
		// return 0.1
	EmitSoundEx({
		sound_name = "MVM.SentryBusterExplode"
		entity = self
	})
	CreateExplosion(ExplosionData(self, 2000, {
		radius = 300
		icon = "sentry buster"
	}))

	self.SetHealth(-1000)
	self.TakeDamageCustom(null, null, self.GetActiveWeapon(), Vector(0, 0, 100), self.GetOrigin(), 100, DMG_GENERIC, TF_DMG_CUSTOM_TELEFRAG)
}


/** 
 * @param {CTFPlayer} self
 */
function BallRechargeThink(self) {
	local scope = self.GetScriptScope().MacroAttribsData
	if(scope.hasballs == false || !self.IsAlive()) {
		self.DisplayHudText("", "0 0 0", [-1, -1], 0.5, 3)
		return -1
	}
	local text = "Ball Recharge:\n"
	local ballweps = array(3, null)

	foreach (weapon in scope.BallWeapons) {
		if(!IsValidEntity(weapon))
			continue
		ballweps[weapon.GetSlot()] = weapon
	}
	scope.BallWeapons = ballweps

	foreach (weapon in scope.BallWeapons) {
		if(!IsValidEntity(weapon))
			continue
		text += format("[%d]: ", weapon.GetSlot())

		local scp = weapon.GetScriptScope()
		local last_shot = scp.LastBallShot
		local time_diff = (last_shot + scp.BallRechargeTime) - Time()
		if(time_diff <= 0)
			text += "Ready\n"
		else
			text += format("%.1f\n", time_diff)
	}
	self.DisplayHudText(text, "210 21 235", [0.75, 0.65], 0.5, 3)

	return 0.1
}

/** 
 * @param {CTFPlayer} player
 */
function ApplyStuffOnTaunt(player) {
	local apply_attribs 	= {}
	local remove_attribs 	= {}
	local apply_conds 		= {}
	local remove_conds 		= {}

	if(!("MacroAttribsData" in player.GetScriptScope()))
		return // fucky magic but again

	local data = player.GetScriptScope().MacroAttribsData

	if(data.KillsRequiredForTauntStuff != 0)
	{
		if(data.KillsForTauntStuff < data.KillsRequiredForTauntStuff)
			return // no grant
		data.KillsForTauntStuff -= data.KillsRequiredForTauntStuff
	}


	local apply_attribs_strs 	= player.GetWeaponsAttributeString("add attributes on taunt", 		"", {only_values = true})
	local remove_attribs_strs 	= player.GetWeaponsAttributeString("remove attributes on taunt", 	"", {only_values = true})
	local apply_conds_strs 		= player.GetWeaponsAttributeString("add conds on taunt", 			"", {only_values = true})
	local remove_conds_strs 	= player.GetWeaponsAttributeString("remove conds on taunt", 		"", {only_values = true})

	apply_attribs = DecodeForTheBigShittyFunctionYeah(apply_attribs_strs, DecodeAttribAttributeString)
	remove_attribs = DecodeForTheBigShittyFunctionYeah(remove_attribs_strs, DecodeAttribAttributeRemoveString)
	apply_conds = DecodeForTheBigShittyFunctionYeah(apply_conds_strs, DecodeAttribCondString)
	remove_conds = DecodeForTheBigShittyFunctionYeah(remove_conds_strs, DecodeAttribCondRemoveString)

	// PrintTable(apply_attribs)
	// PrintTable(remove_attribs)
	// PrintTable(apply_conds)
	// PrintTable(remove_conds)



	foreach (attrib, /**@type {[float|string]}*/values in apply_attribs) {
		if(typeof values[0] == "string")
			player.AddCustomAttributeString(attrib, values[0], values[1])
		else
			player.AddCustomAttribute(attrib, values[0], values[1])
	}
	foreach (attrib in remove_attribs) {
		player.RemoveCustomAttribute(attrib)
	}
	foreach (cond, duration in apply_conds) {
		player.AddCondEx(cond, duration, player)
	}
	foreach (cond in remove_conds) {
		player.RemoveCondEx(cond, true)
	}

	player.UpdateMovespeed()
}
/** 
 * @param {CTFPlayer} self
 */
function CloakThinking(self) {
	local scope = self.GetScriptScope()
	if(!("MacroAttribsData" in scope)) // fuck you if this happens
		return

	local data = scope.MacroAttribsData

	if(!("CloakSoundsData" in data)) // even more fucky magic!
	{
		data.CloakSoundsData <- {
			cloaksounds = {
				weapons = array(4, "")
				wearables = [] // not a fixed size since no slot
			}
			decloaksounds = {
				weapons = array(4, "")
				wearables = [] // not a fixed size since no slot
			}
		}
	}

	if(!("WasCloaked" in data)) // fuck you again
		data.WasCloaked <- false

	if(self.InCond(TF_COND_STEALTHED)) {
		if(!data.WasCloaked) {
			data.WasCloaked = true

			ApplyCloakStuff(self)
			// POSSIBLY REPLACE COND????
			PlayCustomCloakSounds(self, data.CloakSoundsData.cloaksounds)
		}
	}
	else {
		if(data.WasCloaked) {
			data.WasCloaked = false

			ApplyDeCloakStuff(self)
			PlayCustomCloakSounds(self, data.CloakSoundsData.decloaksounds, false)
		}
	}

	return 0.015
}
/** 
 * @param {CTFPlayer} player
 * @param {table} sound_table
 * @param {bool} cloaking
 */
function PlayCustomCloakSounds(player, sound_table, cloaking = true) {
	local sounds = []
	local slot = player.GetActiveWeaponSlot()
	if(slot > SLOT_UNDEFINED && slot < SLOT_UTILITY)
		sounds.append(sound_table.weapons[slot])

	foreach (sound in sound_table.wearables)
		if(sound.len() != 0)
			sounds.append(sound)
		
	sounds = sounds.filter(@(_index, value) value.len() != 0)

	if(sounds.len() == 0)
		return

	if(cloaking)
		player.StopCloakSounds()
	else
		player.StopDeCloakSounds()

	foreach (sound in sounds) {
		if(sound == "" || sound.len() <= 1)
			continue
		// printl("Playing sound: "+sound.slice(1))
		EmitSoundOn(sound.slice(1), player)
	}
}

/** 
 * @param {CTFPlayer} player
 */
function ApplyCloakStuff(player) {
	local cloak_attribs 	= {}
	local remove_attribs 	= {}
	local decloak_attribs 	= {}
	local cloak_conds 		= {}
	local remove_conds 		= {}

	local cloak_attribs_strs 	= player.GetWeaponsAttributeString("add attributes from cloaking", 		"", {only_values = true})
	local remove_attribs_strs 	= player.GetWeaponsAttributeString("remove attributes from cloaking", 	"", {only_values = true})
	local decloak_attribs_strs 	= player.GetWeaponsAttributeString("add attributes from decloaking", 	"", {only_values = true})
	local cloak_conds_strs 		= player.GetWeaponsAttributeString("add conds from cloaking", 			"", {only_values = true})
	local remove_conds_strs 	= player.GetWeaponsAttributeString("remove conds from cloaking", 		"", {only_values = true})


	cloak_attribs = DecodeForTheBigShittyFunctionYeah(cloak_attribs_strs, DecodeAttribAttributeString)
	remove_attribs = DecodeForTheBigShittyFunctionYeah(remove_attribs_strs, DecodeAttribAttributeRemoveString)
	decloak_attribs = DecodeForTheBigShittyFunctionYeah(decloak_attribs_strs, DecodeAttribAttributeString)
	cloak_conds = DecodeForTheBigShittyFunctionYeah(cloak_conds_strs, DecodeAttribCondString)
	remove_conds = DecodeForTheBigShittyFunctionYeah(remove_conds_strs, DecodeAttribCondRemoveString)
	
	foreach (attrib, values in cloak_attribs) {
		if(typeof values[0] == "string")
			player.AddCustomAttributeString(attrib, values[0], values[1])
		else
			player.AddCustomAttribute(attrib, values[0], values[1])
	}
	foreach (attrib in remove_attribs) {
		player.RemoveCustomAttribute(attrib)
	}
	foreach (attrib, _values in decloak_attribs) {
		player.RemoveCustomAttribute(attrib)
	}
	foreach (cond, duration in cloak_conds) {
		player.AddCondEx(cond, duration, player)
	}
	foreach (cond in remove_conds) {
		player.RemoveCondEx(cond, true)
	}

	player.UpdateMovespeed()
}
/** 
 * @param {CTFPlayer} player
 */
function ApplyDeCloakStuff(player) {
	local decloak_attribs 	= {}
	local remove_attribs 	= {}
	local cloak_attribs 	= {}
	local decloak_conds 	= {}
	local remove_conds 		= {}

	local decloak_attribs_strs 	= player.GetWeaponsAttributeString("add attributes from decloaking", 	"", {only_values = true})
	local remove_attribs_strs 	= player.GetWeaponsAttributeString("remove attributes from decloaking", "", {only_values = true})
	local cloak_attribs_strs 	= player.GetWeaponsAttributeString("add attributes from cloaking", 		"", {only_values = true})
	local decloak_conds_strs 	= player.GetWeaponsAttributeString("add conds from decloaking", 		"", {only_values = true})
	local remove_conds_strs 	= player.GetWeaponsAttributeString("remove conds from decloaking", 		"", {only_values = true})


	decloak_attribs = DecodeForTheBigShittyFunctionYeah(decloak_attribs_strs, DecodeAttribAttributeString)
	remove_attribs = DecodeForTheBigShittyFunctionYeah(remove_attribs_strs, DecodeAttribAttributeRemoveString)
	cloak_attribs = DecodeForTheBigShittyFunctionYeah(cloak_attribs_strs, DecodeAttribAttributeString)
	decloak_conds = DecodeForTheBigShittyFunctionYeah(decloak_conds_strs, DecodeAttribCondString)
	remove_conds = DecodeForTheBigShittyFunctionYeah(remove_conds_strs, DecodeAttribCondRemoveString)
	
	foreach (attrib, values in decloak_attribs) {
		if(typeof values[0] == "string")
			player.AddCustomAttributeString(attrib, values[0], values[1])
		else
			player.AddCustomAttribute(attrib, values[0], values[1])
	}
	foreach (attrib in remove_attribs) {
		player.RemoveCustomAttribute(attrib)
	}
	foreach (attrib, _values in cloak_attribs) {
		player.RemoveCustomAttribute(attrib)
	}
	foreach (cond, duration in decloak_conds) {
		player.AddCondEx(cond, duration, player)
	}
	foreach (cond in remove_conds) {
		player.RemoveCondEx(cond, true)
	}

	player.UpdateMovespeed()
}

/** 
 * @param {CTFPlayer} player
 */
function PrecacheCloakSounds(player) {
	local scope = player.GetScriptScope()

	if(!("MacroAttribsData" in scope)) // fuck you magic!!!
		scope.MacroAttribsData <- {}

	if(!("CloakSoundsData" in scope.MacroAttribsData)) // even more fucky magic!
	{
		scope.MacroAttribsData.CloakSoundsData <- {
			cloaksounds = {
				weapons = array(4, "")
				wearables = [] // not a fixed size since no slot
			}
			decloaksounds = {
				weapons = array(4, "")
				wearables = [] // not a fixed size since no slot
			}
		}
	}

	local CloakSounds = scope.MacroAttribsData.CloakSoundsData.cloaksounds
	local DeCloakSounds = scope.MacroAttribsData.CloakSoundsData.decloaksounds

	/** @type {[CEconEntity|CTFWeaponBase]} */
	local weps = player.GetWeapons().extend(player.GetSlotWearables())
	foreach (weapon in weps) {
		local decloak_sound = weapon.GetAttributeString("replace decloak sound", "")
		local cloak_sound = weapon.GetAttributeString("replace cloak sound", "")

		local iswep = weapon instanceof CTFWeaponBase && weapon.GetClassname() != "tf_weapon_invis"

		// printf("Decloak sound for \"%s\" : \"%s\"\n", weapon.tostring(), decloak_sound)
		// printf("Cloak sound for   \"%s\" : \"%s\"\n", weapon.tostring(), cloak_sound)

		if(decloak_sound != "") {
			PrecacheScriptSound(decloak_sound)
			if(iswep)
				DeCloakSounds.weapons[weapon.GetSlot()] = "_"+decloak_sound
			else
				DeCloakSounds.wearables.append("_"+decloak_sound)
		}
			
		if(cloak_sound != "") {
			PrecacheScriptSound(cloak_sound)
			if(iswep)
				CloakSounds.weapons[weapon.GetSlot()] = "_"+cloak_sound
			else
				CloakSounds.wearables.append("_"+cloak_sound)
		}
	}

	// PrintTable(scope.MacroAttribsData.CloakSoundsData)
}


::MicroAttributesEvents <- {
	function OnGameEvent_post_inventory_application(params) {
		local player = GetPlayerFromUserID(params.userid)

		player.ValidateScriptScope()
		local scope = player.GetScriptScope()
		if(!("MacroAttribsData" in scope))
			scope.MacroAttribsData <- {}
		local data = scope.MacroAttribsData

		local function setval(name, val) {
			if(name in data)
				data[name] = val
			else
				data[name] <- val
		}

		setval("BallWeapons", array(3, null))
		setval("hasballs", false)
		setval("BaseDisabledButtons", player.GetWearableAttributeValue("disable buttons", 0))
		setval("BaseIgnoredBySentry", player.GetWearableAttributeValue("ignored by sentrys while active", 0))
		setval("GotAttributesFromTaunt", false)
		setval("LastMinicritRJCheck", 0)
		setval("DoingBusterTaunt", false)
		setval("HasGotTauntAttribs", false)
		setval("WasCloaked", false)
		setval("KillsForTauntStuff", 0)
		setval("KillsRequiredForTauntStuff", player.GetWeaponsAttribute("taunt stuff requires kills", 0, false))
		local cloaksounddata = {
			cloaksounds = {
				weapons = array(4, "")
				wearables = [] // not a fixed size since no slot
			}
			decloaksounds = {
				weapons = array(4, "")
				wearables = [] // not a fixed size since no slot
			}
		}
		setval("CloakSoundsData", cloaksounddata)
		// data.BallWeapons <- array(3, null)
		// data.hasballs <- false
		// data.BaseDisabledButtons <- player.GetWearableAttributeValue("disable buttons", 0)
		// data.BaseIgnoredBySentry <- player.GetWearableAttributeValue("ignored by sentrys while active", 0)
		// data.GotAttributesFromTaunt <- false
		// data.LastMinicritRJCheck <- 0
		// data.DoingBusterTaunt <- false
		// data.HasGotTauntAttribs <- false
		// data.WasCloaked <- false
		if(!("GlowEntity" in data))
			data.GlowEntity <- null
		if(data.GlowEntity == null || !data.GlowEntity.IsValid()) {
			data.GlowEntity = CreateByClassname("tf_glow")
			data.GlowEntity.KeyValueFromString("GlowColor", player.GetTeam() == TF_TEAM_RED ? "255 0 0 255" : "0 0 255 255")
			data.GlowEntity.KeyValueFromString("targetname", "glow_on_active")
			SetPropEntity(data.GlowEntity, "m_hTarget", player)
		}
		

		player.EnableButtons(player.GetButtonDisabled())
		player.RemoveFlag(FL_NOTARGET)
		player.SetContextThink("disable buttons", null, 0)
		player.SetContextThink("BallRechargeThink", null, 0)
		player.SetContextThink("my mango is to blow up", null, 0)
		player.SetContextThink("outline while active", null, 0)
		player.SetContextThink("ignored by sentrys while active", null, 0)
		player.SetContextThink("cloaks stuff", null, 0)

		if(player.WeaponsHaveAttribute("disable buttons", 0))
			player.SetContextThink("disable buttons", DisableButtonThink, 0.1)

		if(player.WeaponsHaveAttribute("outline while active", 0))
			player.SetContextThink("outline while active", OutlineWhileActive, 0.1)

		if(player.WeaponsHaveAttribute("ignored by sentrys while active", 0))
			player.SetContextThink("ignored by sentrys while active", SentryIgnoreActive, 0.1)

		if(player.WeaponsHaveAttributeString("add attributes on taunt", "") || player.WeaponsHaveAttributeString("add conds on taunt", ""))
			player.SetContextThink("add stuff on taunt", StuffOnTaunt, 0.1)

		if(player.WeaponsHaveAttribute("blow the fuck up", 0)) {
			player.SetContextThink("my mango is to blow up", ExplodeOnTaunt, 0.1)
			PrecacheScriptSound("MVM.SentryBusterSpin")
			PrecacheScriptSound("MVM.SentryBusterExplode")
		}

		if(player.GetPlayerClass() == TF_CLASS_SPY) { // maybe extend to others with cleaner shit
			PrecacheCloakSounds(player)
			player.SetContextThink("cloaks stuff", CloakThinking, 0.1)
		}

		local weapons = player.GetWeapons()
		foreach (weapon in weapons) {
			if(weapon.GetAttributeString("mod launches ball", "") != "") {
				local str = weapon.GetAttributeString("mod launches ball", "")
				weapon.ValidateScriptScope()
				weapon.GetScriptScope().LastBallShot <- 0.0
				weapon.GetScriptScope().BallRechargeTime <- split(str, " ")[0].tofloat()
				data.BallWeapons[weapon.GetSlot()] = weapon
				data.hasballs = true
			}
			// if(weapon.GetAttributeString("item set idxs", "") != "") {
			// 	itemset_data[weapon instanceof CTFWeaponBase ? weapon.GetSlot() : -1]
			// }
		}

		if(player.WeaponsHaveAttributeString("item set idxs", "")) {
			// local itemdata = {}
			// weapons = player.GetWeapons().extend(player.GetSlotWearables())
			// foreach (weapon in weapons) {
			// 	if(weapon.GetAttributeString("item set idxs")) {
					
			// 	}
			// }
		}

		if(data.hasballs)
			player.SetContextThink("BallRechargeThink", BallRechargeThink, 0.1)

		EntFire("glow_on_active", "kill")
	}
	function OnScriptHook_OnTakeDamage(params) {
		/** @type {CBaseEntity|CTFPlayer} */
		local victim = params.const_entity
		/** @type {CTFPlayer} */
		local attacker = params.attacker
		/** @type {CTFWeaponBase} */
		local weapon = params.weapon

		/** @type {CBaseAnimating} */
		local inflictor = params.inflictor

		if(!attacker || !attacker.IsPlayer())
			return

		local valid_weapon = weapon && weapon.IsWeapon()

		attacker.ValidateScriptScope()
		local scope = attacker.GetScriptScope()
		if(!("MacroAttribsData" in scope))
			return // dont blame me for it not existsing

		local data = scope.MacroAttribsData
		if(!("LastMinicritRJCheck" in data)) // sanity check, if this gets hit, then fuck you, it should not happen
			data.LastMinicritRJCheck <- 0

		if(valid_weapon && weapon.GetAttribute("minicrit while rocket jumping", 0) != 0 && attacker.InAirDueToExplosion() && data.LastMinicritRJCheck+3 < GetFrameCount()) {
			attacker.AddCondEx(143, attacker.GetCondDuration(143)+0.015, attacker) // add it for like 1 frame if in air
			data.LastMinicritRJCheck = GetFrameCount()
		}

		if(inflictor && inflictor.GetClassname() == "tf_projectile_grapplinghook" && valid_weapon) {
			local unhook_time = weapon.GetAttribute("unhook from victim time", -2)
			local next_attack = weapon.GetAttribute("unhook from victim next attack", -2)
			if(unhook_time != -2) {
				EntFireByHandle(attacker, "RunScriptCode", "self.SetGrapplingHookTarget(null, false)", unhook_time, null, null)
			}
			if(next_attack != -2) {
				local str = format("SetPropFloat(self, `m_flNextPrimaryAttack`, Time() + %.1f)", next_attack)
				EntFireByHandle(weapon, "RunScriptCode", str, unhook_time, null, null)
			}
		}

		if(valid_weapon && weapon.GetAttribute("pull enemy towards me", 0) && victim.IsPlayer()) {
			local diff = (victim.GetCenter() - attacker.GetCenter())
			local distance = diff.Length()
			local max_dist = weapon.GetAttribute("pull enemy towards me max speed", 0)
			diff.Norm()
			diff *= distance / weapon.GetAttribute("pull enemy towards me dist mult", 750)
			local force = diff * weapon.GetAttribute("pull enemy towards me", 0)
			// printl(force)
			if(max_dist && force.Length() > max_dist) {
				force *= 1 / force.Length()
				force *= max_dist
			}
			// printl(force)
			victim.ApplyGenericPushbackImpulse(force * -1, attacker)
		}

		if(inflictor && victim.IsPlayer() && victim.WeaponsHaveAttribute("dmg from sentry reduced", 1.0)) {
			if(inflictor.GetClassname() != "tf_projectile_sentryrocket" && inflictor.GetOwner() && inflictor.GetOwner().GetClassname() == "obj_sentrygun") {
				params.damage *= victim.GetWeaponsAttribute("dmg from sentry reduced", 1.0, true)
			}
		}

		if(valid_weapon && victim.IsPlayer() && weapon.GetAttribute("full stun on hit", -1) != -1) {
			victim.StunPlayer(weapon.GetAttribute("full stun on hit", -1), 1, TF_STUN_BOTH|TF_STUN_NO_EFFECTS, attacker)
		}
	}
	function OnGameEvent_player_death(params) {
		local victim = GetPlayerFromUserID(params.userid)
		local attacker = GetPlayerFromUserID(params.attacker)

		if(attacker && attacker.IsPlayer() && attacker.WeaponsHaveAttribute("disguise on kill", 0)) {
			local command = CreateByClassname("point_clientcommand")
			command.KeyValueFromString("targetname", "KILL THIS BITCH")
			EntFireByHandle(command, "command", format("disguise %d -1", victim.GetPlayerClass()), 0.25, attacker, attacker)
			EntFire("KILL THIS BITCH", "kill", "", 0.3)
		}

		if(attacker && attacker.IsPlayer())
		{
			if(!("MacroAttribsData" in attacker.GetScriptScope()))
				return // magic fucker
			local data = attacker.GetScriptScope().MacroAttribsData

			if(data.KillsRequiredForTauntStuff != 0)
			{
				data.KillsForTauntStuff++
			}
		}
	}
}
__CollectGameEventCallbacks(MicroAttributesEvents)