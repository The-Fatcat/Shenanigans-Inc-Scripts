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

	/** 
	 * @param {table} input
	 */
	local function OhMyGodJustUnFuckThisShit(input) {
		local _time = Time()
		local _remove = []
		foreach (attrib, data in input) {
			if(data.remove_time > _time)
				continue
			local def = data.def_value
			local is_str = typeof def == "string"
			foreach (/**@type {CEconEntity}*/weapon in self.GetWeapons().extend(self.GetSlotWearables())) {
				local orig = 0
				if(is_str) {
					orig = weapon.GetAttributeString(attrib, def)
					weapon.AddAttributeString(attrib, def, 0)
					weapon.AddAttributeString(attrib, orig, 0)
				} else {
					orig = weapon.GetAttribute(attrib, def)
					weapon.AddAttribute(attrib, def, 0)
					weapon.AddAttribute(attrib, orig, 0)
				}
			}
			_remove.append(attrib)
		}
		foreach (name in _remove)
			delete input[name]
	}
	OhMyGodJustUnFuckThisShit(data.UnFuckTheCloakShits.cloaking)
	OhMyGodJustUnFuckThisShit(data.UnFuckTheCloakShits.decloaking)

	// PrintTable(GetListenServerHost().GetScriptScope().MacroAttribsData.UnFuckTheCloakShits.decloaking)

	if(self.InCond(TF_COND_STEALTHED)) {
		if(!data.WasCloaked) {
			data.WasCloaked = true

			ApplyCloakStuff(self, data)
			// POSSIBLY REPLACE COND????
			PlayCustomCloakSounds(self, data.CloakSoundsData.cloaksounds)
		}
	}
	else {
		if(data.WasCloaked) {
			data.WasCloaked = false

			ApplyDeCloakStuff(self, data)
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
 * @param {table} data
 */
function ApplyCloakStuff(player, data) {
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


	cloak_attribs = DecodeForTheBigShittyFunctionYeah(cloak_attribs_strs, DecodeAttribUnFuckedAttributeString)
	remove_attribs = DecodeForTheBigShittyFunctionYeah(remove_attribs_strs, DecodeAttribAttributeRemoveString)
	decloak_attribs = DecodeForTheBigShittyFunctionYeah(decloak_attribs_strs, DecodeAttribAttributeString)
	cloak_conds = DecodeForTheBigShittyFunctionYeah(cloak_conds_strs, DecodeAttribCondString)
	remove_conds = DecodeForTheBigShittyFunctionYeah(remove_conds_strs, DecodeAttribCondRemoveString)


	// PrintTable(cloak_attribs)
	// PrintTable(remove_attribs)
	// PrintTable(decloak_attribs)
	// PrintTable(cloak_conds)
	// PrintTable(remove_conds)
	
	foreach (attrib, values in cloak_attribs) {
		if(typeof values[0] == "string")
			player.AddCustomAttributeString(attrib, values[0], values[1])
		else
			player.AddCustomAttribute(attrib, values[0], values[1])

		data.UnFuckTheCloakShits.cloaking[attrib] <- {
			remove_time = Time() + values[1]
			def_value = values[2]
		}

		// printf("Applied Attribute \"%s\" onto %s with a value of \"%s\" with a duration of %.02f seconds\n", attrib, player.tostring(), values[0].tostring(), values[1])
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
 * @param {table} data
 */
function ApplyDeCloakStuff(player, data) {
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


	decloak_attribs = DecodeForTheBigShittyFunctionYeah(decloak_attribs_strs, DecodeAttribUnFuckedAttributeString)
	remove_attribs = DecodeForTheBigShittyFunctionYeah(remove_attribs_strs, DecodeAttribAttributeRemoveString)
	cloak_attribs = DecodeForTheBigShittyFunctionYeah(cloak_attribs_strs, DecodeAttribAttributeString)
	decloak_conds = DecodeForTheBigShittyFunctionYeah(decloak_conds_strs, DecodeAttribCondString)
	remove_conds = DecodeForTheBigShittyFunctionYeah(remove_conds_strs, DecodeAttribCondRemoveString)

	// PrintTable(decloak_attribs)
	// PrintTable(decloak_conds)
	
	foreach (attrib, values in decloak_attribs) {
		if(typeof values[0] == "string")
			player.AddCustomAttributeString(attrib, values[0], values[1])
		else
			player.AddCustomAttribute(attrib, values[0], values[1])

		data.UnFuckTheCloakShits.decloaking[attrib] <- {
			remove_time = Time() + values[1]
			def_value = values[2]
		}

		// printf("Applied Attribute \"%s\" onto %s with a value of \"%s\" with a duration of %.02f seconds\n", attrib, player.tostring(), values[0].tostring(), values[1])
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

class ::CustomCondition {
	/** @type {string} */
	m_szName = null
	/** @type {CTFPlayer} */
	m_hOuter = null


	/** @type {float} */
	m_flRemoveTime = null

	/** @type {function|null} */
	m_OnTakeDamage = null

	/** @type {function|null} */
	m_OnApply = null

	/** 
	 * @param {string} name
	 * @param {CTFPlayer} outer
	 * @param {function|null} ontakedmg
	 * @param {function|null} onapply
	 */
	constructor(name, outer, duration, ontakedmg = null, onapply = null) {
		this.m_szName = name
		this.m_hOuter = outer

		this.m_OnApply = onapply
		this.m_OnTakeDamage = ontakedmg

		OnApply(duration)
	}

	function SetOnApply(onapply = null) {
		m_OnApply = onapply
	}
	function SetOnTakeDamage(ontakedmg = null) {
		m_OnTakeDamage = ontakedmg
	}

	/** 
	 * @param {table} params
	 */
	function OnTakeDamage(params) {
		if(m_flRemoveTime < Time())
			return
		if(m_OnTakeDamage != null)
			m_OnTakeDamage(params)
	}

	/** 
 	 * @param {float} duration
	 */
	function OnApply(duration) {
		m_flRemoveTime = Time() + (duration < 0 ? 10000000 : duration)
		
		if(m_OnApply != null)
			m_OnApply()
	}
}

/** 
 * @param {CTFPlayer} self
 */
function ShoveThink(self) {
	// local data = self.GetScriptScope().MacroAttribsData

	// local weapons = data.ShoveWeapons

	// foreach (weapon in weapons) {
	// }

	local active = self.GetActiveWeapon()
	if(!IsValidEntity(active))
		return 0.1
	active.ValidateScriptScope()

	if(active.GetAttributeString("custom shove", "") == "")
		return 0.1

	local scope = active.GetScriptScope()

	local active_shove = scope.ShoveHitTime != -1

	// in future
	if(active_shove && scope.ShoveHitTime > Time()) {
		self.AddCustomAttribute("disable weapon switch", 1, 1.0)
		return 0.05
	}

	if(active_shove && scope.ShoveHitTime < Time()) {
		scope.ShoveHitTime = -1
		PeformShove(self, active)
		// PERFORM ACTUAL SHOVE HIT

		return 0.05 // rather not have INSTANT SHOVES
	}

	if(scope.ShoveRecoverTime >= Time()) {
		self.AddCustomAttribute("disable weapon switch", 1, 0.2)
		if(scope.ShoveRecoverTime - 0.3 < Time())
			self.AddCustomAttribute("disable weapon switch", 0, -1)
	}

	if(scope.ShoveRecoverTime >= Time())
		return 0.05

	self.AddCustomAttribute("disable weapon switch", 0, -1)

	if(scope.ShoveHitTime != -1 && scope.ShoveHitTime < Time()) {
		scope.ShoveHitTime = -1
		PeformShove(self, active)
		// PERFORM ACTUAL SHOVE HIT

		return 0.05 // rather not have INSTANT SHOVES
	}

	if(self.GetButtons() & IN_ATTACK2) {
		scope.ShoveRecoverTime = Time() + scope.ShoveRecharge
		scope.ShoveHitTime = Time() + scope.ShoveHitDelay
	}

	return 0.05
}

/** 
 * @param {CTFPlayer} player
 * @param {CTFWeaponBase} weapon
 */
function PeformShove(player, weapon) {
	local eye_pos = player.EyePosition()
	local center = player.GetCenter()

	local Enemies = []
	for (local i = 0; i <= MaxClients().tointeger(); i++) {
		local plr = PlayerInstanceFromIndex(i)

		if(!IsValidPlayer(plr))
			continue

		if(!plr.IsAlive())
			continue

		if(plr.GetTeam() == TF_TEAM_SPECTATOR || !AreEnemies(plr, player))
			continue

		if( (center - plr.GetCenter()).LengthSqr() > ( 150.0*150.0 )  )
			continue

		if(!CanPointSeePoint(eye_pos, plr.EyePosition()))
			continue

		Enemies.append(plr)
	}


	// hey shitass, this is genuinly so fucked
	// i just want to kill myself
	// this so fucking annoyhing to deal with
	// ehy cant it just work like normal
	// and play the fuckign annimation'
	// on other ufkcing models

	// i am not giving any fucking indicator then
	// this is fucking stupid that i dont want to live anymore

	// i am not okay right now

	/** @type {CBaseAnimating}*/
	// local arms = player.GetViewModel(0)
	// local arm_model = arms.GetModelName()
	// // printl(arms)
	// // printl(arm_model)
	// // printl(arms.LookupSequence("shove"))
	// // printl(arms.LookupSequence("shove2"))
	// local seqval = arms.LookupSequence("shove") || arms.LookupSequence("shove2") || arms.LookupSequence("ss_alt_fire")
	// if(seqval == -1) {
	// 	arms.SetModel("models/weapons/v_models/v_typewriter.mdl")
	// 	seqval = arms.LookupSequence("shove2")
	// }
	// arms.ResetSequence(seqval)
	// local function fucker(self) {
	// 	if(GetPropEntity(self, "m_hWeapon") == weapon)
	// 		self.SetModel(arm_model)
	// }
	// arms.SetContextThink("delayed fix", fucker, 1.0)

	if(Enemies.len() == 0)
		return

	local forward = player.EyeAngles().Forward()

	local trace = {
		start = eye_pos
		end = eye_pos + (forward * 50.0)
		ignore = player
		hullmin = Vector(-16, -16, -16)
		hullmax = Vector(16, 16, 16)
		mask = MASK_SHOT_HULL

		filter = function( entity ) {
			if(Enemies.find(entity) != null)
				return TRACE_STOP
			return TRACE_CONTINUE
		}
	}
	TraceHullFilter(trace)

	if(trace.hit && trace.enthit) {
		/** @type {CTFPlayer} */
		local victim = trace.enthit
		if(!victim.IsPlayer())
			return
		EmitSoundOn("Weapon_Hands.PushImpact", player)

		victim.ApplyGenericPushbackImpulse((victim.GetOrigin() - player.GetOrigin()).Normalized() * 400.0, player)

		local damage = weapon.GetAttribute("shove damage", 1.0)
		local damage_pos = player.GetOrigin() + (forward * 50.0)
		local force = (Vector() + forward).Normalized()
		// Calculate an impulse large enough to push a 75kg man 4 in/sec per point of damage
		force *= (damage * (75 * 4)) * ((1.0 / damage) * 80)
		victim.TakeDamageCustom(weapon, player, weapon, force, damage_pos, damage, DMG_MELEE|DMG_NEVERGIB|DMG_CLUB, 0)
	}

	// local name = weapon.GetModelName()
	// printl(weapon.GetModelName())
	// printl(weapon.GetViewModel(0))
	// weapon.SetCustomViewModel("models/weapons/v_models/v_typewriter.mdl")
	// weapon.SetModel("models/weapons/v_models/v_typewriter.mdl")
	// weapon.ResetSequence(weapon.LookupSequence("shove"))
	// local arms = player.GetViewModel(0)
	// printl(player.GetViewModel(0).GetModelName())
	// printl(weapon.LookupSequence("shove"))
	// // weapon.ResetSequence()

	// arms.SetModel(arm_model)

	// printl(weapon.GetModelName())
	// printl(weapon.GetViewModel(0))
	// weapon.SetModel(name)
	// weapon.SetCustomViewModel("")

}



::MicroAttributesEvents <- {
	function OnGameEvent_post_inventory_application(params) {
		local player = GetPlayerFromUserID(params.userid)

		player.ValidateScriptScope()
		local scope = player.GetScriptScope()
		if(!("MacroAttribsData" in scope))
			scope.MacroAttribsData <- {}
		local data = scope.MacroAttribsData

		local function setval(name, val, clear=true) {
			if(name in data && clear)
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
		setval("CloakSoundsData", {
			cloaksounds = {
				weapons = array(4, "")
				wearables = [] // not a fixed size since no slot
			}
			decloaksounds = {
				weapons = array(4, "")
				wearables = [] // not a fixed size since no slot
			}
		})
		setval("UnFuckTheCloakShits", {
			cloaking = {
				// KEY is attribute name
				// VALUE is a table
				// 		SAID table containes 2 keys
				//				remove_time
				//				def_value
			}
			decloaking = {}
		})

		setval("CustomConditions", {})
		setval("HasShove", false)
		setval("ShoveWeapons", array(3, null))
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
			weapon.ValidateScriptScope()
			local wep_scope = weapon.GetScriptScope()

			if(weapon.GetAttributeString("mod launches ball", "") != "") {
				local str = weapon.GetAttributeString("mod launches ball", "")
				wep_scope.LastBallShot <- 0.0
				wep_scope.BallRechargeTime <- split(str, " ")[0].tofloat()
				data.BallWeapons[weapon.GetSlot()] = weapon
				data.hasballs = true
			}

			// should be in format "recharge_time hit_delay"
			if(weapon.GetAttributeString("custom shove", "") != "") {
				data.HasShove = true
				data.ShoveWeapons[weapon.GetSlot()] = weapon
				local tdata = split(weapon.GetAttributeString("custom shove", ""), " ")
				// how long a shove takes to recover after actually hitting
				wep_scope.ShoveRecharge <- tdata[0].tofloat()
				// how long until a shove hits after activating
				wep_scope.ShoveHitDelay <- tdata.len() < 2 ? 0.2 : tdata[1].tofloat()

				// when will the shove recharge
				wep_scope.ShoveRecoverTime <- 0.0
				// when will the shove hit (-1 when not during a shove)
				wep_scope.ShoveHitTime <- -1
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

		if(data.HasShove)
			player.SetContextThink("shove think", ShoveThink, 0.1)

		EntFire("glow_on_active", "kill")
		EntFire("tf_wearable", "RunScriptCode", "if(IsValidEntity(self) && startswith(self.GetModelName(), `models/player/santa/`) && IsValidPlayer(self.GetOwner())) self.GetOwner().RemoveWearable(self)", 0.1, null)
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
			return // dont blame me for it not existing

		victim.ValidateScriptScope()
		local vscope = victim.GetScriptScope()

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
		if(valid_weapon && victim.IsPlayer() && weapon.GetAttribute("force slot on hit", -1) != -1) {
			local slot = weapon.GetAttribute("force slot on hit", -1)
			EntFireByHandle(victim, "RunScriptCode", format("self.SwapToWeaponSlot(%d)", slot), 0)
		}

		if(valid_weapon && victim.IsPlayer() && attacker.IsPlayer()) {
			if(weapon.GetAttribute("no full crit against tranq", 0) && victim.InCond(136)) { // TF2C_COND_TRANQUILIZED
				attacker.AddCustomAttribute("crits_become_minicrits", 1, 0.015)
				EntFireByHandle(attacker.GetActiveWeapon(), "RunScriptCode", "local function a(v)self.AddAttribute(`crits_become_minicrits`,v,0);local v=self.GetAttribute(`crits_become_minicrits`,0);a(0);a(v)", 0.03)
			}
		}

		if(valid_weapon && victim.IsPlayer()) {
			// NOT THE BEST BUT FUCK YOU!!!!
			if(params.damage_type == (DMG_CLUB|DMG_NEVERGIB|DMG_BLAST_SURFACE) && params.damage == 1 && params.damage_custom == 0) {
				params.damage = weapon.GetAttribute("shove damage", 1).tointeger()
			}
		}

		if(victim.IsPlayer()) {
			if(!("MacroAttribsData" in vscope))
				return // dont blame me for it not existing
			local vdata = vscope.MacroAttribsData

			if(vdata.CustomConditions.len() != 0) {
				foreach (/**@type {CustomCondition}*/cond in vdata.CustomConditions) {
					// PrintClass(cond)
					cond.OnTakeDamage(params)
				}
			}
		}

		if(valid_weapon && victim.IsPlayer()) {
			if(!("MacroAttribsData" in vscope))
				return // dont blame me for it not existing

			local custom_conds = vscope.MacroAttribsData.CustomConditions

			local function ATTR(name, def=0) return weapon.GetAttribute(name, def) != def
			local function GETATTR(name, def=0) return weapon.GetAttribute(name, def)

			local MarkforKritz = ATTR("apply mark for crits on hit") || (ATTR("apply mark for crits on backstab") && params.damage_custom == TF_DMG_CUSTOM_BACKSTAB)|| (ATTR("apply mark for crits on headshot") && params.damage_custom == TF_DMG_CUSTOM_HEADSHOT)
			// if(weapon.GetAttribute("apply mark for crits on hit", -1) != -1 || weapon.GetAttribute("apply mark for crits on backstab", -1) != -1) {
			if(MarkforKritz) {
				local duration = GETATTR("apply mark for crits on hit") || GETATTR("apply mark for crits on backstab")
				if(!("mark for crits" in custom_conds)) {
					custom_conds["mark for crits"] <- CustomCondition("mark for crits", victim, duration, 
					function(params) {
						params.damage_type = params.damage_type | Constants.FDmgType.DMG_ACID
						params.crit_type = 2
					},
					function () {
						victim.AddCondEx(TF_COND_MARKEDFORDEATH, duration, victim)
					})
				} else {
					custom_conds["mark for crits"].SetOnApply(function() victim.AddCondEx(TF_COND_MARKEDFORDEATH, duration, victim))
					custom_conds["mark for crits"].OnApply(duration)
				}
			}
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