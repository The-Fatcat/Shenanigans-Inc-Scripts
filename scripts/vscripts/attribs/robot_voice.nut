
Mapbase.LoadCustomSoundscriptFile("scripts/game_sounds_vo_mvm.txt")

for (local i = 0; i <= MaxClients().tointeger(); i++) {
	local player = PlayerInstanceFromIndex(i)
	if(!IsValidEntity(player))
		continue
	player.ValidateScriptScope()
	Hooks.Remove("ModifyEmitSoundParams", format("RobotVoice_%d", player.entindex()))
}

::RobotVoiceEvents <- {
	function OnGameEvent_post_inventory_application(params) {
		local player = GetPlayerFromUserID(params.userid)

		player.ValidateScriptScope()

		local scope = player.GetScriptScope()
		scope.LastRobotVoiceCheck <- 0.0
		scope.HasRobotVoice <- player.GetWeaponsAttribute("use robot voice", 0, false, {self=true}) != 0

		// better than format
		local context = "RobotVoice_"+player.entindex()
		Hooks.Remove("ModifyEmitSoundParams", context)
		Hooks.Add(player.GetScriptScope(), "ModifyEmitSoundParams", function(params)
		{
			/** @type {string} */
			local sound = params.GetSoundName()
			if(sound.find(self.PlayerClassToName()) == null)
				return 
			if(sound.find("MVM") != null || sound.find("mvm") != null)
				return 
			// dont check so often
			if(LastRobotVoiceCheck <= Time() - 1.5) {
				HasRobotVoice = self.GetWeaponsAttribute("use robot voice", 0, false, {self=true}) != 0
				LastRobotVoiceCheck = Time()
			}

			if(HasRobotVoice) {
				local name = split(sound, ".")
				local new_name = name[0]+".MVM_"+name[1]
				PrecacheScriptSound(new_name)

				// WACKY FUCKING FIX LEL
				params.SetSoundName(new_name)
				EmitSoundParamsOn(params, self)
				params.SetSoundName("")
			}

			// printl(sound)
		}, context)
	}
}
__CollectGameEventCallbacks(RobotVoiceEvents)