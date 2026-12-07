
::MeleeHealSmack <- {
	function OnScriptEvent_melee_smack(params) {
		local player = params.player

		local active = player.GetActiveWeapon()

		if(active.GetAttribute("melee heal allies on hit", 0) == 0)
			return // not your turn

		local eyepos = player.EyePosition()
		local Forward = player.EyeAngles().Forward()

		local trace = {
			start = eyepos,
			end = eyepos + (Forward * 150),
			ignore = player,
			mask = MASK_PLAYERSOLID
		}

		TraceLineEx(trace)
		// if(!IsDedicatedServer())
			// DebugDrawLine_vCol(eyepos, eyepos + (Forward * 150), Vector(255, 255, 255), false, 3)

		if(trace.hit && IsValidPlayer(trace.enthit) && player.GetTeam() == trace.enthit.GetTeam())
		{
			local healamount = HealPlayer(trace.enthit, active.GetAttribute("melee heal allies on hit", 0))
			if(healamount != 0) {
				trace.enthit.EmitSound("Medigun.DrainCharge")
				// DispatchParticleEffect(trace.enthit.GetTeam() == TF_TEAM_RED ? "healthgained_red" : "healthgained_blu", trace.enthit.EyePosition(), Vector(0, 0, 0))
				SendGlobalGameEvent("player_healonhit", { // shows on victims hud and makes particle
					entindex = trace.enthit.entindex()
					amount = healamount
				})
			}
		}
	}
}
__CollectGameEventCallbacks(MeleeHealSmack)