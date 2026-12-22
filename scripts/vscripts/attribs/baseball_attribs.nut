Entities.EnableEntityListening()

::BASEBALL_GRAVITY <- -13 - (1.0/30.0)
::debug_ball <- false

::BaseballAttributes <- {
	// visual
	"ball model" 						: ""
	"ball model scale" 					: 1
	"ball skin" 						: -1
	"ball color" 						: "255 255 255"
	"ball launch sound" 				: ""
	"ball hit sound" 					: ""

	// physics
	"ball speed mult" 					: 1
	"ball gravity mult" 				: 1
	"ball launch angle" 				: "-5 0 0"
	"ball launch offset" 				: "32 0 -25"
	"ball lifetime" 					: -1
	"ball hitbox size mult" 			: 1	
	"ball max bounces" 					: 0

	"ball damage" 						: 15
	"ball heal on hit" 					: 0	
	"ball no stun" 						: 0	
	"ball kill icon"					: "" // defaults to "ball"
	"ball hit teammate attribute"		: ""
	"ball hit enemy attribute"			: ""
	// these attribute ones use the format
	// "attribute name=value=duration|"
	// where `=` is the seperator, and `|` is to separate attributes
	// leaving duration blank will result in infinite duration
	// leaving value blank results in a value of 0
	"ball hit teammate cond"			: ""
	"ball hit teammate self cond"		: ""
	"ball hit enemy cond"				: ""
	"ball hit enemy self cond"			: ""
	// these attributes use the format
	// "condnumber duration|"
	// where ` ` is the seperator, and `|` is to separate conditions

	// explosion
	"ball explodes"						: 0
	"ball explosion damage" 			: 0	
	"ball explosion always gib"			: 0
}

/** 
 * @param {Vector} point
 * @param {CBaseEntity} ent
 * @param {float} pad padding
 * @returns {bool}
 */
function PointHitsEntity(point, ent, pad)
{
	if(!IsValidEntity(ent))
		return false
    local mins = ent.GetOrigin() + ent.GetBoundingMins()
    local maxs = ent.GetOrigin() + ent.GetBoundingMaxs()

	if (point.x < mins.x - pad || point.x > maxs.x + pad)
    	return false
	if (point.y < mins.y - pad || point.y > maxs.y + pad) 
    	return false
	if (point.z < mins.z - pad || point.z > maxs.z + pad) 
    	return false
    return true
}

/** 
 * @param {integer} amount
 * @param {CTFPlayer|null} healer
 * @returns {integer} how much health was healed
 */
function CTFPlayer::Heal(amount, healer = null) {
	local health = GetHealth()
	local maxhealth = GetMaxHealth()

	if(health > maxhealth)
		return 0

	local new_health = health + amount
	if(new_health > maxhealth)
		new_health = maxhealth

	SetHealth(new_health.tointeger())

	SendGlobalGameEvent("player_healonhit", {
		entindex = entindex()
		amount = amount
	})

	if(IsValidPlayer(healer)) {
		SendGlobalGameEvent("player_healed", {
			patient = GetUserID()
			healer = healer.GetUserID()
			amount = amount
		})
	}

	return new_health - health
}

// classes are my FAVOURITE
class ::BaseballData {
	/** @type {CBaseEntity} */
	m_hOuter = null
	/** @type {CBaseEntity} */
	m_hTrail = null

	/** @type {table} */
	m_tHitEntitys = null

	/** @type {[integer]} */
	m_tHitTeammates = null

	/** @type {[CTFPlayer|CTFBot]} */
	m_LastMates = null

	/** @type {float} */
	m_LastMatesCheck = null

	/** @type {table} */
	m_Attributes = null

	/** @type {integer} */
	m_iBounces = null

	constructor(outer) {
		this.m_hOuter = outer
		this.m_hTrail = null
		this.m_tHitEntitys = {}
		this.m_tHitTeammates = []
		this.m_LastMates = []
		this.m_Attributes = {}
		this.m_iBounces = 0
		this.m_LastMatesCheck = 0
	}
}

function GetBaseballAttribs(ball) {
	local weapon = GetPropEntity(ball, "m_hLauncher")
	local ret_tbl = {}
	foreach (attrib, defval in BaseballAttributes) {
		local value = defval
		if(IsValidEntity(weapon)) {
			if(typeof defval == "string")
				value = "" + weapon.GetAttributeString(attrib, defval)
			else 
				value = weapon.GetAttribute(attrib, defval)
		}
		
		// horrible hack job
		if(attrib == "ball color")
			value = DecodeAttribVectorString(value)
		if(attrib == "ball launch angle")
			value = DecodeAttribVectorString(value).ToQAngle()
		if(attrib == "ball launch offset")
			value = DecodeAttribVectorString(value)
		if(attrib.find("cond") != null && value != "")
			value = DecodeAttribCondString(value)
		if(endswith(attrib, "attribute"))
			value = DecodeAttribAttributeString(value)
			
		ret_tbl[attrib] <- value
	}
	return ret_tbl
}

/** 
 * @type {function}
 * @param {CBaseAnimating} self
 * @returns {integer}
 */
function BaseballInit(self) {
	// local launcher = GetPropEntity(self, "m_hLauncher")
	local owner = self.GetOwner()
	local scope = self.GetScriptScope()
	scope.BaseballData <- BaseballData(self)

	local attributes = GetBaseballAttribs(self)
	scope.BaseballData.m_Attributes = attributes

	/**@type {BaseballData} */
	scope.BaseballData.m_hTrail = null

	local physobj = self.GetPhysicsObject()

	if(owner && owner.IsAlive() && owner.IsCritBoosted())
		SetPropBool(self, "m_bCritical", true)

	// Physics
	// replace starting velocity and Angle

	// local eyefwd = owner.EyeAngles().Forward()
	// local eyeup = owner.EyeAngles().Up()
	// local eyeleft = owner.EyeAngles().Left() * -1.0 // now its the left lol
	// local offset = attributes["ball launch offset"]
	// local origin = owner.EyePosition() + (eyefwd * offset.x) + (eyeleft * offset.y) + (eyeup * offset.z)
	// self.SetContextThink("DelayedOrigin", function(self) {printl(self.GetOrigin());self.SetAbsOrigin(origin)}, 0.01)
	// self.SetAbsOrigin(origin)
	// printl("test : " +origin)
	// if(debug_ball)
		// DebugDrawBox(self.GetOrigin(), self.GetBoundingMins(), self.GetBoundingMaxs(), 0, 0, 255, 0, 5)

	local base_vel = GetPhysVelocity(physobj).Length()
	local ang_offset = attributes["ball launch angle"] * min(attributes["ball gravity mult"], 1.0)
	// local offset = QAngle()
	local forward = (owner.EyeAngles() + ang_offset).Forward()
	local vel = ((Vector(forward.x, forward.y, 0) * attributes["ball speed mult"]) + Vector(0, 0, forward.z)) * base_vel
	SetPhysVelocity(physobj, vel, Vector(RandomInt(-500, 500), RandomInt(-500, 500), RandomInt(-500, 500)))

	if(attributes["ball gravity mult"] == 0)
		physobj.EnableGravity(false)
	scope.gravity <- attributes["ball gravity mult"]

	// visual stuff
	if(attributes["ball model"] != "") {
		self.SetModelSimple(attributes["ball model"])
		local particle_name = "throwable_trail_"+(self.GetTeam() == 3 ? "blue" : "red")
		if(GetPropBool(self, "m_bCritical"))
			particle_name += "_crit"
		PrecacheParticleSystem(particle_name)
		AttachEntityParticle(self, particle_name, 1, "trail")
		// NOT GOOD!!
		// YELL AT ME LATER IS 2 FUCKING AM
	}
		
	self.SetModelScale(attributes["ball model scale"], 0)
	self.SetRenderColorVector(attributes["ball color"])
	if(attributes["ball skin"] >= 0)
		self.SetSkin(attributes["ball skin"])

	// damage
	self.SetSize(self.GetBoundingMins() * fabs(attributes["ball hitbox size mult"]), self.GetBoundingMaxs() * fabs(attributes["ball hitbox size mult"]))

	// sound
	if(attributes["ball launch sound"] != "" && attributes["ball launch sound"].find(".") != null) {
		local sound = attributes["ball launch sound"]
		PrecacheSound(sound)
		PrecacheScriptSound(sound)
		// EmitSoundOn(sound, owner)
		EmitSoundEx({ 
			sound_name = sound, 
			entity = owner 
		})
	}

	if(attributes["ball lifetime"] >= 0.0) {
		self.SetContextThink("Explode", BaseballExplode, attributes["ball lifetime"])
	}

	if(attributes["ball hit teammate attribute"].len() != 0 || attributes["ball hit teammate cond"].len() != 0) {
		self.SetContextThink("BaseballTeammateCollide", BaseballTeammateCollide, 0)
	}

	scope.BaseballData.m_Attributes = attributes
	// PrintTable(scope.BaseballData.m_Attributes)
	// PrintTable(self.GetScriptScope())
	return -1
}

/** 
 * @param {CBaseAnimating} self
 */
function BaseballTeammateCollide(self) {
	if(!IsValidEntity(self))
		return -1
	/** @type {BaseballData} */
	local data = self.GetScriptScope().BaseballData
	local owner = self.GetOwner()
	local radius = 75
	// DebugDrawBox(self.GetOrigin(), Vector(-radius, -radius, -radius), Vector(radius, radius, radius), 255, 255, 255, 0, 0.1)

	if(data.m_LastMatesCheck <= Time()) {
		data.m_LastMates = []
		data.m_LastMatesCheck = Time() + 0.05
		EntitiesInSphere(data.m_LastMates, 32, self.GetOrigin(), radius, 1)
		data.m_LastMates = data.m_LastMates.filter(@(_i, plr) plr.GetTeam() == self.GetTeam() && plr != owner)
		data.m_LastMates = data.m_LastMates.filter(@(_i, plr) data.m_tHitTeammates.find(plr.entindex()) == null)
	}

	// calculate once
	local apply_attribs = {}
	if(data.m_Attributes["ball hit teammate attribute"].len() != 0) {
		local attrib_data = data.m_Attributes["ball hit teammate attribute"]
		foreach (attrib, data in attrib_data) {
			local value = data[0]
			local duration = data[1]
			try {value = value.tofloat()} catch(e){}
			try {duration = duration.tofloat()} catch(e){}

			apply_attribs[attrib] <- [value, duration]
		}
	}
	local apply_conds = {}
	if(data.m_Attributes["ball hit teammate cond"].len() != 0) {
		local cond_data = data.m_Attributes["ball hit teammate cond"]
		foreach (cond, duration in cond_data) {
			apply_conds[cond] <- duration
		}
	}
	foreach (player in data.m_LastMates)
	{
		if(!IsValidPlayer(player))
			continue
		// DebugDrawLine_vCol(self.GetOrigin(), player.GetCenter(), Vector(128, 128, 128), false, 2.0)
		if(PointHitsEntity(self.GetOrigin(), player, 10.0)) { // touching if pass
			data.m_tHitTeammates.append(player.entindex())
			// DebugDrawBox(player.GetOrigin(), player.GetBoundingMins(), player.GetBoundingMaxs(), 255, 255, 0, 0, 1)

			if(apply_attribs.len() != 0) {
				foreach(attrib, data in apply_attribs) {
					if(typeof data[0] == "string")
						player.AddCustomAttributeString(attrib, data[0], data[1])
					else
						player.AddCustomAttribute(attrib, data[0], data[1])
				}
			}
			if(apply_conds.len() != 0) {
				foreach(cond, duration in apply_conds) {
					player.AddCondEx(cond, duration, owner)
				}
			}
		}
	}

	if(data.m_Attributes["ball hit teammate self cond"].len() != 0) {
		local cond_data = data.m_Attributes["ball hit teammate self cond"]
		foreach (cond, duration in cond_data) {
			owner.AddCondEx(cond, duration, owner)
		}
	}

	return 0.01
}

function BaseballThink(self) {
	if(!IsValidEntity(self))
		return -1

	/** @type {BaseballData} */
	local data = self.GetScriptScope().BaseballData

	if(data.m_Attributes["ball max bounces"] != 0 && data.m_iBounces >= data.m_Attributes["ball max bounces"]) {
		self.SetContextThink("Explode", BaseballExplode, 0)
		return -1
	}

	local phys = self.GetPhysicsObject()
	if(!phys)
		return -1

	local gravity = self.GetScriptScope().gravity
	local velocity = GetPhysVelocity(phys)
	if(!phys.IsGravityEnabled())
		return 0.015
	
	// reverse regular gravity
	SetPhysVelocity(phys, Vector(velocity.x, velocity.y, velocity.z - BASEBALL_GRAVITY), self.GetPhysAngularVelocity())
	velocity = GetPhysVelocity(phys)
	SetPhysVelocity(phys, Vector(velocity.x, velocity.y, velocity.z + (BASEBALL_GRAVITY * gravity)), self.GetPhysAngularVelocity())

	if(debug_ball)
		DebugDrawBox(self.GetOrigin(), self.GetBoundingMins(), self.GetBoundingMaxs(), 255, 128, 0, 0, 0.55)

	return 0.015
}

/** 
 * @param {CBaseAnimating} self
 */
function BaseballExplode(self) {
	if(!IsValidEntity(self))
		return -1
	/** @type {BaseballData} */
	local data = self.GetScriptScope().BaseballData
	if(IsValidEntity(data.m_hTrail)) {
		data.m_hTrail.AcceptInput("Stop", "", null, null)
		EntFireByHandle(data.m_hTrail, "Kill", "", 0.1, null, null)
	}
	if(data.m_Attributes["ball explodes"] != 0) {
		local damage = data.m_Attributes["ball damage"] || data.m_Attributes["ball explosion damage"]
		CreateExplosion(ExplosionData(self.GetOwner(), damage, {
			weapon 		= GetPropEntity(self, "m_hLauncher")
			origin 		= self.GetOrigin()
			radius 		= data.m_Attributes["ball explodes"]
			alwaysgib 	= data.m_Attributes["ball explosion always gib"]
		}))
	}
	EntFireByHandle(self, "Kill", "", 0, null, null)
}

/** 
 * @type {function}
 * @param {CBaseEntity} _entity
 * @param {float} _speed
 * @param {Vector} _point
 * @param {Vector} _normal
 */
function BaseballCollision(_entity, _speed, _point, _normal) {
	self.GetScriptScope().BaseballData.m_iBounces++
}

/** 
 * @type {function}
 * @param {CBaseEntity} entity
 */
function OnBaseBallSpawned(entity) {
	if(!IsValidEntity(entity))
		return

	if(!startswith(entity.GetClassname(), "tf_projectile"))
		return

	local name = entity.GetClassname().slice(14)
	if(["stun_ball", "ball_ornament", "ball_attributed"].find(name) == null)
		return

	/** @type {CTFPlayer} */
	local owner = entity.GetOwner()
	owner.ValidateScriptScope()

	local str = ""
	if(owner.GetActiveWeapon())
		str = owner.GetActiveWeapon().GetAttributeString("ball launch sound", "")

	if(str != "" && str.find(".") != null) {
		Hooks.Add(owner.GetScriptScope(), "ModifyEmitSoundParams", function(params)
		{
			local sound = params.GetSoundName()
			if(sound == "Weapon_BaseballBat.HitBall")
			{
				params.SetVolume(0)
				params.SetSoundLevel(0)
				params.SetFlags(4)
			}
		}, format("StopBaseballHit_%d", owner.entindex()))
	}
	else {
		Hooks.Remove("ModifyEmitSoundParams", format("StopBaseballHit_%d", owner.entindex()))
	}

	entity.ValidateScriptScope()
	if(entity.GetScriptScope() == null)
		entity.ValidateScriptScope()

	if(entity.GetScriptScope() == null)
		return // something fucked up if its still not valid
	
	entity.GetScriptScope().BaseballData <- BaseballData(entity)
	entity.GetScriptScope().BaseballData.m_Attributes = GetBaseballAttribs(entity)
	entity.GetScriptScope().spawn_time <- Time()

	entity.SetContextThink("init baseball", BaseballInit, 0)
	entity.SetContextThink("Baseball Think", BaseballThink, 0.016)

	if(debug_ball)
		DebugDrawBox(entity.GetOrigin(), entity.GetBoundingMins(), entity.GetBoundingMaxs(), 0, 255, 0, 0, 5)
	Hooks.Add(entity.GetScriptScope(), "VPhysicsCollision", BaseballCollision, "BaseballCollision")
}

Hooks.Add(this, "OnEntitySpawned", OnBaseBallSpawned, "baseball_spawn")

function ContextKill(self) {
	if(IsValidEntity(self))
		self.Kill()
}

::BaseballEvents <- {
	function OnScriptHook_OnTakeDamage(params)
	{
		/** @type {CBaseEntity|CTFPlayer} */
		local victim = params.const_entity

		if(params.damage_custom != TF_DMG_CUSTOM_BASEBALL || !victim.IsPlayer())
			return

		local ball = Entities.FindByClassnameNearest("tf_projectile_stun_ball", params.damage_position, 15)
		if(ball == null)
			ball = Entities.FindByClassnameNearest("tf_projectile_ball_ornament", params.damage_position, 15)
		if(ball == null)
			ball = Entities.FindByClassnameNearest("tf_projectile_ball_attributed", params.damage_position, 15)

		if(!ball)
			return
		params.inflictor = ball
		params.damage_type = DMG_CLUB | DMG_PREVENT_PHYSICS_FORCE

		/** @type {CTFPlayer} */
		local owner = ball.GetOwner()

		local scope = ball.GetScriptScope()
		if(!("BaseballData" in scope))
			return
		/** @type {BaseballData} */
		local data = scope.BaseballData
		data.m_iBounces++
		
		data.m_Attributes = GetBaseballAttribs(ball) // get attribs because fucky
		
		local kill_icon = null
		if(data.m_Attributes["ball kill icon"] != "") {
			kill_icon = Entities.CreateByClassname("info_teleport_destination")
			kill_icon.KeyValueFromString("classname", data.m_Attributes["ball kill icon"])
			kill_icon.SetContextThink("Kill", ContextKill, 0)
		}

		if(IsValidEntity(kill_icon)) {
			params.inflictor = kill_icon
			params.damage_bonus_provider = ball
			params.damage_custom = 0
		}
		
		// PrintTable(data.m_Attributes["ball hit enemy attribute"])
		if(data.m_Attributes["ball hit enemy attribute"].len() != 0) {
			local attribs = data.m_Attributes["ball hit enemy attribute"]
			foreach (attrib, data in attribs) {
				local value = data[0]
				local duration = data[1]
				try {value = value.tofloat()} catch(e){}
				try {duration = duration.tofloat()} catch(e){}

				if(typeof value == "string")
				{
					victim.AddCustomAttributeString(attrib, value, duration)
				}
				else {
					victim.AddCustomAttribute(attrib, value, duration)
				}
			}
		}

		// if(data.m_Attributes["ball damage"] != 0) {
			params.damage = data.m_Attributes["ball damage"]
		// }

		if(GetPropBool(ball, "m_bCritical")) {
			params.damage_type = params.damage_type | DMG_CRITICAL // blame eminoma
		}

		if(data.m_Attributes["ball heal on hit"] != 0 && IsValidPlayer(owner)) {
			owner.Heal(data.m_Attributes["ball heal on hit"], owner)
		}

		if(data.m_Attributes["ball no stun"] != 0) {
			SetPropInt(victim, "m_Shared.m_flMovementStunTime", 0)
			victim.RemoveCondEx(TF_COND_STUNNED, true)
		}

		if(data.m_Attributes["ball hit sound"] != "" && data.m_Attributes["ball hit sound"].find(".") != null) {
			local sound = data.m_Attributes["ball hit sound"]
			PrecacheSound(sound)
			PrecacheScriptSound(sound)
			EmitSoundEx({ 
				sound_name = sound, 
				entity = victim 
			})
		}

		if(data.m_Attributes["ball hit enemy cond"].len() != 0) {
			local cond_data = data.m_Attributes["ball hit enemy cond"]
			foreach (cond, duration in cond_data) {
				victim.AddCondEx(cond, duration, owner)
			}
		}
		if(data.m_Attributes["ball hit enemy self cond"].len() != 0) {
			local cond_data = data.m_Attributes["ball hit enemy self cond"]
			foreach (cond, duration in cond_data) {
				owner.AddCondEx(cond, duration, owner)
			}
		}
		// DebugDrawBox(ball.GetOrigin(), ball.GetBoundingMins(), ball.GetBoundingMaxs(), 255, 0, 0, 0, 5)
	}
}
__CollectGameEventCallbacks(BaseballEvents)