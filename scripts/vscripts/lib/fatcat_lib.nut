::CONST <- getconsttable()
::ROOT <- getroottable()


// I need to add vscript diagnosis into extension!
if(false) {
	// Extend from entities!
	/** 
	 * Stores choreo scenes and cleans them up when a later scene in the list begins playing.
	 * @type {class} 
	*/
	class ::CSceneListManager extends CBaseEntity {}
	/** 
	 * 
	 * @type {class} 
	*/
	class ::CBaseTrigger extends CBaseEntity {}
	/** 
	 * Server-side camera entity
	 * @type {class} 
	*/
	class ::CTriggerCamera extends CBaseEntity {}
	/** 
	 * The base class for goal entities used to control NPC behavior.
	 * @type {class} 
	*/
	class ::CAI_GoalEntity extends CBaseEntity {}
	/** 
	 * An entity which gives contextual pointers for NPCs.
	 * @type {class} 
	*/
	class ::CAI_Hint extends CBaseEntity {}
	/** 
	 * All entities which could be used as filters.
	 * @type {class} 
	*/
	class ::CBaseFilter extends CBaseEntity {}
	/** 
	 * An entity which loads keyvalues from an external data file.
	 * @type {class} 
	*/
	class ::CLogicExternalData extends CBaseEntity {}
	/** 
	 * The base class for grenades.
	 * @type {class} 
	*/
	class ::CBaseGrenade extends CBaseAnimating {}
	/** 
	 * Ragdoll physics prop.
	 * @type {class} 
	*/
	class ::CRagdollProp extends CBaseAnimating {}
	/** 
	 * Commentary nodes which play commentary in commentary mode.
	 * @type {class} 
	*/
	class ::CPointCommentaryNode extends CBaseAnimating {}
	/** 
	 * The base class used by prop doors, such as prop_door_rotating.
	 * @type {class} 
	*/
	class ::CBasePropDoor extends CBaseAnimating {}
	/** 
	 * Animating models which support dynamic animation layers/overlays.
	 * @type {class} 
	*/
	class ::CBaseAnimatingOverlay extends CBaseAnimating {}
	/** 
	 * The base class for four-wheel physics vehicles.
	 * @type {class} 
	*/
	class ::CPropVehicle extends CBaseAnimating {}
	/** 
	 * Special weapon class with tons of hooks
	 * @type {class} 
	*/
	class ::CWeaponCustomScripted extends CBaseCombatWeapon {}
	/** 
	 * The base class all NPCs derive from.
	 * @type {class} 
	*/
	class ::CAI_BaseNPC extends CBaseCombatCharacter {}
	/** 
	 * Lunchbox weapon class
	 * @type {class} 
	*/
	class ::CTFLunchBox extends CTFWeaponBase {}

	// custom extends
	/** 
	 * The base class for NPCs which act in complex choreo scenes.
	 * @type {class} 
	*/
	class ::CAI_BaseActor extends CAI_BaseNPC {}
	/** 
	 * The filter_script entity which allows VScript functions to hook onto filter methods.
	 * @type {class} 
	*/
	class ::CFilterScript extends CBaseFilter {}
	/** 
	 * The base class for driveable vehicles.
	 * @type {class} 
	*/
	class ::CPropVehicleDriveable extends CPropVehicle {}

	// custom!
	/** 
	 * Manager for NPC squads.
	 * @type {class} 
	*/
	class ::CAI_SquadManager {}
	/** 
	 * CDebugOverlayScriptHelper (very helpful)
	 * @type {class} 
	*/
	class ::CDebugOverlayScriptHelper {}
	/** 
	 * 
	 * @type {class} 
	*/
	class ::surfacedata_t {}
	/** 
	 * 
	 * @type {class} 
	*/
	class ::csurface_t {}
	/** 
	 * A 3x4 matrix transform.
	 * @type {class} 
	*/
	class ::matrix3x4_t {}
	/** 
	 * 
	 * @type {class} 
	*/
	class ::CUserCmd {}
	/** 
	 * Global state system.
	 * @type {class} 
	*/
	class ::CGlobalState {}
	/** 
	 * 
	 * @type {class} 
	*/
	class ::EmitSound_t {}
	/** 
	 * Provides an interface to convars. (is just `Convars` class)
	 * @type {class} 
	*/
	class ::CConvars {}
	/** 
	 * The container of the game’s rules, handling behavior which could be different on a game-by-game basis.
	 * @type {class} 
	*/
	class ::CGameRules {}
	/** 
	 * NPC squads used for schedule coordination, sharing information about enemies, etc.
	 * @type {class} 
	*/
	class ::CAI_Squad {}
	/** 
	 * trace_t
	 * @type {class} 
	*/
	class ::CGameTrace {}
	/** 
	 * Network messages
	 * @type {class} 
	*/
	class ::CNetMsg {}
	/** 
	 * also called `GlobalSys`
	 * @type {class} 
	*/
	class ::CGlobalSys {}
	/** 
	 * 
	 * @type {class} 
	*/
	class ::Color {}
	/** 
	 * Accesses functions related to localization strings.
	 * @type {class} 
	*/
	class ::CLocalize {}
	/** 
	 * 
	 * @type {class} 
	*/
	class ::FireBulletsInfo_t {}
	/** 
	 * 
	 * @type {class} 
	*/
	class ::scriptanimevent_t {}
	/** 
	 * Accessor for information about an enemy.
	 * @type {class} 
	*/
	class ::AI_EnemyInfo_t {}
	/** 
	 * A sound NPCs can hear.
	 * @type {class} 
	*/
	class ::CSound {}
	/** 
	 * The global list of AI nodes.
	 * @type {class} 
	*/
	class ::CAI_Network {}
	/** 
	 * Manager which handles sensed objects.
	 * @type {class} 
	*/
	class ::CAI_SensedObjectsManager {}
	/** 
	 * Handler for four-wheel vehicle physics.
	 * @type {class} 
	*/
	class ::CFourWheelVehiclePhysics {}
	/** 
	 * The ammo type definition manager.
	 * @type {class} 
	*/
	class ::CAmmoDef {}
	/** 
	 * Damage information handler.
	 * @type {class} 
	*/
	class ::CTakeDamageInfo {}
	/** 
	 * Expresser class for complex speech.
	 * @type {class} 
	*/
	class ::CAI_Expresser {}
	/** 
	 * literally nothing
	 * @type {class} 
	*/
	class ::cplane_t {}
	/** 
	 * All-purpose Mapbase system primarily used for map-specific files.
	 * @type {class} 
	*/
	class ::CMapbaseSystem {}
	/** 
	 * VPhysics object class.
	 * @type {class} 
	*/
	class ::IPhysicsObject {}
	/** 
	 * [Does not exist on wiki!]
	 * @type {class} 
	*/
	class ::stream {}
	/** 
	 * Does not exist on wiki!]
	 * @type {class} 
	*/
	class ::CScriptVoteIssue {}
}

if (!("ConstantNamingConvention" in ROOT)) // make sure folding is only done once
{
	foreach (enum_table in Constants)
	{
		foreach (name, value in enum_table)
		{
			if (value == null)
				value = 0

			if(name in ROOT)
				continue

			CONST[name] <- value
			ROOT[name] <- value
		}
	}
}

::TF_TEAM_UNASSIGNED 			<- 0
::TF_TEAM_SPECTATOR 			<- 1

///////// Stun Flags
::TF_STUN_NONE					<- 0
::TF_STUN_MOVEMENT				<- (1<<0)
::TF_STUN_CONTROLS				<- (1<<1)
::TF_STUN_MOVEMENT_FORWARD_ONLY	<- (1<<2)
::TF_STUN_SPECIAL_SOUND			<- (1<<3)
::TF_STUN_DODGE_COOLDOWN		<- (1<<4)
::TF_STUN_NO_EFFECTS			<- (1<<5)
::TF_STUN_LOSER_STATE			<- (1<<6)
::TF_STUN_BY_TRIGGER			<- (1<<7)
::TF_STUN_BOTH					<- TF_STUN_MOVEMENT | TF_STUN_CONTROLS
::TF_STUN_SOUND					<- (1<<8)

//////// Slot indexs
::SLOT_UNDEFINED <- -1
::SLOT_PRIMARY   <- 0
::SLOT_SECONDARY <- 1
::SLOT_MELEE     <- 2
::SLOT_UTILITY   <- 3
::SLOT_BUILDING  <- 4
::SLOT_PDA       <- 5
::SLOT_PDA2      <- 6
::SLOT_COUNT     <- 7

::OBJ_DISPENSER 				<- 0
::OBJ_TELEPORTER				<- 1
::OBJ_SENTRY 					<- 2
::OBJ_SAPPER 					<- 3
::OBJ_JUMPPAD 					<- 4
::OBJ_COUNT						<- 5

::TRACE_MAX <- 65536
::MASK_PLAYERSOLID <- 33636363
::MASK_WORLD 					<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW)
::TF_JUMP_MIN_SPEED		<- 268.3281572999747

////////// Particle Attachment
::PATTACH_ABSORIGIN 		<- 0 
::PATTACH_ABSORIGIN_FOLLOW 	<- 1
::PATTACH_CUSTOMORIGIN 		<- 2
::PATTACH_POINT 			<- 3
::PATTACH_POINT_FOLLOW 		<- 4
::PATTACH_WORLDORIGIN 		<- 5
::PATTACH_ROOTBONE_FOLLOW 	<- 6

///////// Redefined DMG_ types
::DMG_USE_HITLOCATIONS 							<- DMG_AIRBOAT
::DMG_HALF_FALLOFF 								<- DMG_RADIATION
::DMG_CRITICAL 									<- DMG_ACID
::DMG_RADIUS_MAX 								<- DMG_ENERGYBEAM
::DMG_IGNITE 									<- DMG_PLASMA
::DMG_FROM_OTHER_SAPPER 						<- DMG_PLASMA
::DMG_USEDISTANCEMOD 							<- DMG_SLOWBURN
::DMG_NOCLOSEDISTANCEMOD 						<- DMG_POISON
::DMG_MELEE 									<- DMG_BLAST_SURFACE
::DMG_DONT_COUNT_DAMAGE_TOWARDS_CRIT_RATE 		<- DMG_DISSOLVE

///////// TFCOLLISION_GROUP
::TFCOLLISION_GROUP_GRENADES							<- 20
::TFCOLLISION_GROUP_OBJECT								<- 21
::TFCOLLISION_GROUP_OBJECT_SOLIDTOPLAYERMOVEMENT		<- 22
::TFCOLLISION_GROUP_COMBATOBJECT						<- 23
::TFCOLLISION_GROUP_ROCKETS								<- 24
::TFCOLLISION_GROUP_RESPAWNROOMS						<- 25
::TFCOLLISION_GROUP_PUMPKIN_BOMB						<- 26
::TFCOLLISION_GROUP_ROCKET_BUT_NOT_WITH_OTHER_ROCKETS	<- 27

::FLAREGUN_AFTERBURN_DURATION <- 7.5
::FLAREGUN_BURN_DAMAGE <- 4.0       

::PlayerClassNames <- array(TF_CLASS_COUNT_ALL, "unknown")
PlayerClassNames[TF_CLASS_SCOUT] 		= "Scout"
PlayerClassNames[TF_CLASS_SOLDIER] 		= "Soldier"
PlayerClassNames[TF_CLASS_PYRO] 		= "Pyro"
PlayerClassNames[TF_CLASS_DEMOMAN] 		= "Demoman"
PlayerClassNames[TF_CLASS_HEAVYWEAPONS] = "Heavy"
PlayerClassNames[TF_CLASS_ENGINEER] 	= "Engineer"
PlayerClassNames[TF_CLASS_MEDIC] 		= "Medic"
PlayerClassNames[TF_CLASS_SNIPER] 		= "Sniper"
PlayerClassNames[TF_CLASS_SPY] 			= "Spy"
PlayerClassNames[TF_CLASS_CIVILIAN] 	= "Civilian"

::MASK_ALL						<- (0xFFFFFFFF)
::MASK_SOLID					<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_MONSTER|CONTENTS_GRATE)
::MASK_PLAYERSOLID				<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_MONSTER|CONTENTS_GRATE|CONTENTS_PLAYERCLIP)
::MASK_NPCSOLID					<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_MONSTER|CONTENTS_GRATE|CONTENTS_MONSTERCLIP)
::MASK_WATER					<- (CONTENTS_WATER|CONTENTS_MOVEABLE|CONTENTS_SLIME)
::MASK_OPAQUE					<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_OPAQUE)
::MASK_OPAQUE_AND_NPCS			<- (MASK_OPAQUE|CONTENTS_MONSTER)
::MASK_BLOCKLOS					<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_BLOCKLOS)
::MASK_BLOCKLOS_AND_NPCS		<- (MASK_BLOCKLOS|CONTENTS_MONSTER)
::MASK_VISIBLE					<- (MASK_OPAQUE|CONTENTS_IGNORE_NODRAW_OPAQUE)
::MASK_VISIBLE_AND_NPCS			<- (MASK_OPAQUE_AND_NPCS|CONTENTS_IGNORE_NODRAW_OPAQUE)
::MASK_SHOT						<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_MONSTER|CONTENTS_DEBRIS|CONTENTS_HITBOX)
::MASK_SHOT_HULL				<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_MONSTER|CONTENTS_DEBRIS|CONTENTS_GRATE)
::MASK_SHOT_PORTAL				<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_MONSTER)
::MASK_SOLID_BRUSHONLY			<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_GRATE)
::MASK_PLAYERSOLID_BRUSHONLY	<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_PLAYERCLIP|CONTENTS_GRATE)
::MASK_NPCSOLID_BRUSHONLY		<- (CONTENTS_SOLID|CONTENTS_MOVEABLE|CONTENTS_WINDOW|CONTENTS_MONSTERCLIP|CONTENTS_GRATE)
::MASK_NPCWORLDSTATIC			<- (CONTENTS_SOLID|CONTENTS_WINDOW|CONTENTS_MONSTERCLIP|CONTENTS_GRATE)
::MASK_SPLITAREAPORTAL			<- (CONTENTS_WATER|CONTENTS_SLIME)


::DeCloakingSounds <- [
	"Player.Spy_UnCloak"
	"Player.Spy_UnCloakReduced"
	"Player.Spy_UnCloakFeignDeath"
	"Player.Spy_SpeedUnCloak"
]
::CloakingSounds <- [
	"Player.Spy_Cloak"
	"Player.Spy_Cloak"
]

// i aint remaking this shit
enum ProjectileType_t
{
	TF_PROJECTILE_NONE,
	TF_PROJECTILE_BULLET,
	TF_PROJECTILE_ROCKET,
	TF_PROJECTILE_PIPEBOMB,
	TF_PROJECTILE_PIPEBOMB_REMOTE,
	TF_PROJECTILE_SYRINGE,
	TF_PROJECTILE_FLARE,
	TF_PROJECTILE_JAR,
	TF_PROJECTILE_ARROW,
	TF_PROJECTILE_FLAME_ROCKET,
	TF_PROJECTILE_JAR_MILK,
	TF_PROJECTILE_HEALING_BOLT,
	TF_PROJECTILE_ENERGY_BALL,
	TF_PROJECTILE_ENERGY_RING,
	TF_PROJECTILE_PIPEBOMB_PRACTICE,
	TF_PROJECTILE_CLEAVER,
	TF_PROJECTILE_STICKY_BALL,
	TF_PROJECTILE_CANNONBALL,				// 3 
	TF_PROJECTILE_BUILDING_REPAIR_BOLT,
	TF_PROJECTILE_FESTIVE_ARROW,
	TF_PROJECTILE_THROWABLE,
	TF_PROJECTILE_SPELL,
	TF_PROJECTILE_FESTIVE_JAR,
	TF_PROJECTILE_FESTIVE_HEALING_BOLT,
	TF_PROJECTILE_BREADMONSTER_JARATE,
	TF_PROJECTILE_BREADMONSTER_MADMILK,
	TF_PROJECTILE_GRAPPLINGHOOK,
	TF_PROJECTILE_SENTRY_ROCKET,
	TF_PROJECTILE_BREAD_MONSTER,
	TF_PROJECTILE_JAR_GAS,
	TF_PROJECTILE_FLAME_BALL,	

	// Add new entries here!
	TF2C_PROJECTILE_NAIL,
    TF2C_PROJECTILE_BRICK,
    TF2C_PROJECTILE_COIL,
    TF2C_PROJECTILE_MIRV,
    TF2C_PROJECTILE_ARROW,
    TF2C_PROJECTILE_CYCLOPS_GRENADE,
    TF2C_PROJECTILE_HEALGRENADE,
    TF2C_PROJECTILE_UBERGENERATOR,
    TF2C_PROJECTILE_DART,



    TF2C_PROJECTILE_MIRV = 50, // CUSTOM ONES

	TF_NUM_PROJECTILES
}

function ProjectileToType(entity) {
	/** @type {string} */
	local name = entity.GetClassname()
	if(!IsValidEntity(entity) || (!startswith(name, "tf_proj") && !startswith(name, "tf2c_proj")))
		return ProjectileType_t.TF_PROJECTILE_NONE

	if(startswith(name, "tf2c"))
		name = name.slice(16)
	else
		name = name.slice(14)


	// WE LOVE SHIT!
	if(name == "pipe" && GetPropInt(entity, "m_iType") == 3)
							return ProjectileType_t.TF_PROJECTILE_CANNONBALL
	if(name == "pipe_remote" && GetPropInt(entity, "m_iType") == 2)
							return ProjectileType_t.TF_PROJECTILE_PIPEBOMB_PRACTICE

	// if(GetPropInt(entity, "m_iProjectileType") != -1) {
	// 	ClientPrint(null, 3, format("Entity %s: Hit early return with %d", entity.tostring(), GetPropInt(entity, "m_iProjectileType")))
	// 	return GetPropInt(entity, "m_iProjectileType")
	// }

	switch (name) {
	case "rocket": 			return ProjectileType_t.TF_PROJECTILE_ROCKET
	case "pipe": 			return ProjectileType_t.TF_PROJECTILE_PIPEBOMB
	case "pipe_remote": 	return ProjectileType_t.TF_PROJECTILE_PIPEBOMB_REMOTE
	case "syringe": 		return ProjectileType_t.TF_PROJECTILE_SYRINGE
	case "flare": 			return ProjectileType_t.TF_PROJECTILE_FLARE
	case "jar": 			return ProjectileType_t.TF_PROJECTILE_JAR
	case "arrow": 			return ProjectileType_t.TF_PROJECTILE_ARROW
	case "jar_milk":		return ProjectileType_t.TF_PROJECTILE_JAR_MILK
	case "healing_bolt":	return ProjectileType_t.TF_PROJECTILE_HEALING_BOLT
	case "energy_ball":		return ProjectileType_t.TF_PROJECTILE_ENERGY_BALL
	case "energy_ring":		return ProjectileType_t.TF_PROJECTILE_ENERGY_RING
	case "cleaver":			return ProjectileType_t.TF_PROJECTILE_CLEAVER
	case "ball_ornament":	return ProjectileType_t.TF_PROJECTILE_THROWABLE // need unique value!
	case "stun_ball":		return ProjectileType_t.TF_PROJECTILE_THROWABLE // need unique value!
	case "ball_attributed":	return ProjectileType_t.TF_PROJECTILE_THROWABLE // need unique value!
	case "grapplinghook":	return ProjectileType_t.TF_PROJECTILE_GRAPPLINGHOOK
	case "jar_gas":			return ProjectileType_t.TF_PROJECTILE_JAR_GAS
	case "nail":			return ProjectileType_t.TF2C_PROJECTILE_NAIL
	case "brick":			return ProjectileType_t.TF2C_PROJECTILE_BRICK
	case "coil":			return ProjectileType_t.TF2C_PROJECTILE_COIL
	case "grenade_cyclops":	return ProjectileType_t.TF2C_PROJECTILE_CYCLOPS_GRENADE
	case "healgrenade":		return ProjectileType_t.TF2C_PROJECTILE_HEALGRENADE
	case "ubergenerator":	return ProjectileType_t.TF2C_PROJECTILE_UBERGENERATOR
	case "dart":			return ProjectileType_t.TF2C_PROJECTILE_DART

	default:				return ProjectileType_t.TF_PROJECTILE_NONE
	}
}

/** 
 * @param {ProjectileType_t} type
 */
function DoesProjectileHavePhysics(type) {
	switch (type) {
		case ProjectileType_t.TF_PROJECTILE_PIPEBOMB:
		case ProjectileType_t.TF_PROJECTILE_PIPEBOMB_REMOTE:
		case ProjectileType_t.TF_PROJECTILE_JAR:
		case ProjectileType_t.TF_PROJECTILE_JAR_MILK:
		case ProjectileType_t.TF_PROJECTILE_PIPEBOMB_PRACTICE:
		case ProjectileType_t.TF_PROJECTILE_CANNONBALL:
		case ProjectileType_t.TF_PROJECTILE_JAR_GAS:
		case ProjectileType_t.TF_PROJECTILE_CLEAVER:
		case ProjectileType_t.TF_PROJECTILE_THROWABLE: // using for baseballs!
		case ProjectileType_t.TF2C_PROJECTILE_BRICK:
		case ProjectileType_t.TF2C_PROJECTILE_CYCLOPS_GRENADE:
		case ProjectileType_t.TF2C_PROJECTILE_HEALGRENADE:
		case ProjectileType_t.TF2C_PROJECTILE_UBERGENERATOR:
			return true

		default:
			return false
	}
}

/** 
 * @param {integer} slot
 * @returns {CTFWeaponBase|null}
 */
function CTFPlayer::GetWeaponBySlot(slot)
{
	local weapons = GetWeapons()
	foreach (weapon in weapons)
	{
		if(weapon.GetSlot() == slot)
			return weapon
	}
	return null
}

function CTFPlayer::IsInSpawn()
{
	local SpawnRoom = null
	while ((SpawnRoom = Entities.FindByClassname(SpawnRoom, "func_respawnroom")) != null) 
	{
		if(SpawnRoom.GetTeam() == GetTeam())
		{
			if(SpawnRoom.PassesTriggerFilters(this) && SpawnRoom.IsTouching(this))
				return true
		}
	}	
	return false
}

function CTFPlayer::GetMeleeRange(base_val = 48)
{
	local value = base_val
	local weapon = GetWeaponBySlot(SLOT_MELEE)
	if(!IsValidEntity(weapon))
		return 
	if(weapon.GetAttribute("is_a_sword", 0))
		value *= 1.5
	value *= weapon.GetAttribute("melee range multiplier", 1.0)
	return value
}

/** 
 * @type {function}
 * @param {string} message
 * @param {string} color
 * @param {[float]} pos
 * @param {float} holdtime
 * @param {integer} channel
 */
function CTFPlayer::DisplayHudText(message, color = "255 255 255", pos = [-1, -1], holdtime = 0.5, channel = 1)
{
	local text = FindByName(null, "GlobalGameText")
	if(!text) {
		text = SpawnEntityFromTable("game_text", {targetname = "GlobalGameText", holdtime = 0.5})
		text.ValidateScriptScope()
	}
		
	local text_scope = text.GetScriptScope()
	if (!("Last_Message" in text_scope))
		text_scope.Last_Message <- ""


	if (text_scope.Last_Message != message)
	{
		text_scope.Last_Message = message
		text.KeyValueFromString("message", message)
	}

	text.KeyValueFromString("color", color)
	text.KeyValueFromFloat("x", pos[0])
	text.KeyValueFromFloat("y", pos[1])
	text.KeyValueFromFloat("holdtime", holdtime)
	text.KeyValueFromInt("channel", channel)
	
	text.AcceptInput("Display", "", this, this)
	// PurgeString(message)
}

/** 
 * @returns {[CTFWeaponBase]}
 */
function CTFPlayer::GetWeapons()
{
	local weapons = {}
	GetAllWeapons(weapons)
	return weapons.values()
}

/** 
 * @param {bool} disguises
 * @param {bool} halloween_mask
 * @returns {[CEconEntity]}
 */
function CTFPlayer::GetWearables(disguises = false, halloween_mask = true) {
	local wearables = []
	for (local child = FirstMoveChild(); child; child = child.NextMovePeer())
	{
		if (!startswith(child.GetClassname(), "tf_wearable"))
			continue

		if(disguises == false && NetProps.HasProp(child, "m_bDisguiseWearable") && GetPropBool(child, "m_bDisguiseWearable") == true)
			continue

		if(halloween_mask == false && startswith(child.GetModelName(), "models/player/halloween") && child.GetModelName().find("mask") != null)
			continue
		
		wearables.append(child)
	}
	return wearables
}

/** 
 * @returns {CTFWeaponBase|null}
 */
function CTFPlayer::GetSapper()
{
	foreach (weapon in GetWeapons())
	{
		if(weapon.GetClassname() == "tf_weapon_builder")
			return weapon
	}
	return null
}


/** 
 * @returns {[CEconEntity]}
 */
function CTFPlayer::GetSlotWearables(disguises = false, halloween_mask = true)
{
	/** @type {[CTFWeaponBase]} */
	local weapons = GetWeapons()
	/** @type {[CBaseAnimating]} */
	local wearables = GetWearables(disguises, halloween_mask)

	foreach (weapon in weapons) {
		local index = wearables.find(GetPropEntity(weapon, "m_hExtraWearable"))
		if(index != null)
			wearables.remove(index)
	}

	return wearables
}

/** 
 * @param {integer} slot
 * @returns {CTFWeaponBase|null}
 */
function CTFPlayer::GetWeaponInSlot(slot)
{
	local weapons = GetWeapons()
	foreach (weapon in weapons)
	{
		if(weapon.GetSlot() == slot)
			return weapon
	}

	return null

	// local items = GetSlotWearables()
	// foreach (item in items) {
	//     printl(item instanceof CBaseCombatWeapon)
	//     printl(item instanceof CEconEntity)
	// }
	// PrintArray(items)
}

/** 
 * @param {string} attribute
 * @param {float} defval
 * @returns {bool}
 */
function CTFPlayer::WeaponsHaveAttribute(attribute, defval, active=false) {
	/** @type {[CTFWeaponBase|CEconEntity]} */
	local weapons = GetWeapons().extend(GetSlotWearables())
	foreach (weapon in weapons) {
		if(weapon.IsWeapon() && active && weapon.GetAttribute("provide on active", 0) && GetActiveWeapon() != weapon)
			continue
		if(weapon.GetAttribute(attribute, defval) != defval)
			return true
	}
	return false
}
/** 
 * @param {string} attribute
 * @param {float} defval
 * @returns {bool}
 */
function CTFPlayer::WearablesHaveAttribute(attribute, defval) {
	/** @type {[CTFWeaponBase|CEconEntity]} */
	local weapons = GetSlotWearables()
	foreach (weapon in weapons) {
		if(weapon.GetAttribute(attribute, defval) != defval)
			return true
	}
	return false
}
/** 
 * @param {string} attribute
 * @param {string} defval
 * @returns {bool}
 */
function CTFPlayer::WearablesHaveAttributeString(attribute, defval) {
	/** @type {[CTFWeaponBase|CEconEntity]} */
	local weapons = GetSlotWearables()
	foreach (weapon in weapons) {
		if(weapon.GetAttributeString(attribute, defval) != defval)
			return true
	}
	return false
}
/** 
 * @param {string} attribute
 * @param {string} defval
 * @returns {bool}
 */
function CTFPlayer::WeaponsHaveAttributeString(attribute, defval, active=false) {
	/** @type {[CTFWeaponBase|CEconEntity]} */
	local weapons = GetWeapons().extend(GetSlotWearables())
	foreach (weapon in weapons) {
		if(weapon.IsWeapon() && active && weapon.GetAttribute("provide on active", 0) && GetActiveWeapon() != weapon)
			continue
		if(weapon.GetAttributeString(attribute, defval) != defval)
			return true
	}
	return false
}
/** 
 * @param {string} attribute
 * @param {string} defval
 */
function CTFPlayer::WeaponsGetAttributeString(attribute, defval, active=false) {
	/** @type {[CTFWeaponBase|CEconEntity]} */
	local weapons = GetWeapons().extend(GetSlotWearables())
	foreach (weapon in weapons) {
		if(weapon.IsWeapon() && active && weapon.GetAttribute("provide on active", 0) && GetActiveWeapon() != weapon)
			continue
		if(weapon.GetAttributeString(attribute, defval) != defval)
			return weapon.GetAttributeString(attribute, defval)
	}
	return defval
}

/** 
 * @param {string} attribute
 * @param {float} defval
 * @returns {float}
 */
function CTFPlayer::GetWearableAttributeValue(attribute, defval) {
	// if(!WeaponsHaveAttribute(attribute, defval))
		// return defval

	/** @type {[CEconEntity]} */
	local weapons = GetSlotWearables()
	foreach (weapon in weapons) {
        if(weapon.GetAttribute(attribute, defval) != defval)
            return weapon.GetAttribute(attribute, defval)
    }
    return defval
}
/** 
 * @param {string} attribute
 * @param {float} defval
 * @returns {float}
 */
function CTFPlayer::GetWeaponAttributeValue(attribute, defval) {

	/** @type {[CTFWeaponBase]} */
	local weapons = GetWeapons()
	foreach (weapon in weapons) {
        if(weapon.GetAttribute(attribute, defval) != defval)
            return weapon.GetAttribute(attribute, defval)
    }
    return defval
}
/** 
 * @param {string} attribute
 * @param {string} defval
 * @returns {string}
 */
function CTFPlayer::GetWearableStringAttributeValue(attribute, defval) {
	// if(!WeaponsHaveAttribute(attribute, defval))
		// return defval

	/** @type {[CEconEntity]} */
	local weapons = GetSlotWearables()
	foreach (weapon in weapons) {
        if(weapon.GetAttributeString(attribute, defval) != defval)
            return weapon.GetAttributeString(attribute, defval)
    }
    return defval
}

/** 
 * @param {string} attribute
 * @param {float} defval
 * @returns {CEconEntity|null}
 */
function CTFPlayer::FindWearableByAttributeValue(attribute, defval, value) {
	/** @type {[CEconEntity]} */
	local weapons = GetSlotWearables()
	foreach (weapon in weapons) {
		local val = weapon.GetAttribute(attribute, defval)
        if(val != defval && val == value)
            return weapon
    }
    return null
}

/** 
 * @param {string} attribute
 * @param {float} defval
 * @returns {CTFWeaponBase|null}
 */
function CTFPlayer::FindWeaponByAttributeValue(attribute, defval, value) {
	/** @type {[CTFWeaponBase]} */
	local weapons = GetWeapons()
	foreach (weapon in weapons) {
		local val = weapon.GetAttribute(attribute, defval)
        if(val != defval && val == value)
            return weapon
    }
    return null
}
/** 
 * @param {string} attribute
 * @param {string} defval
 * @returns {CTFWeaponBase|null}
 */
function CTFPlayer::FindWeaponByAttributeStringValue(attribute, defval, value) {
	/** @type {[CTFWeaponBase]} */
	local weapons = GetWeapons()
	foreach (weapon in weapons) {
		local val = weapon.GetAttributeString(attribute, defval)
        if(val != defval && val == value)
            return weapon
    }
    return null
}

/** 
 * @param {string} attribute
 * @param {float} defval
 * @returns {CTFWeaponBase|null}
 */
function CTFPlayer::FindWearableOrWeaponByAttributeValue(attribute, defval, value) {
	/** @type {[CTFWeaponBase|CEconEntity]} */
	local weapons = GetWeapons().extend(GetSlotWearables())
	foreach (weapon in weapons) {
		local val = weapon.GetAttribute(attribute, defval)
        if(val != defval && val == value)
            return weapon
    }
    return null
}
/** 
 * @type {function}
 * @param {string} attribute
 * @param {float|integer} defval
 * @param {bool} mult
 * @param {bool} disguises
 * @param {bool} halloween_mask
 * 
 * @returns {float|integer}
 */
function CTFPlayer::GetAttributesFromWearables(attribute, defval, mult, disguises = false, halloween_mask = true) {
	local value = mult ? 1.0 : 0.0
	/** @type {[CEconEntity]} */
	local weapons = GetSlotWearables(disguises, halloween_mask)
	foreach (weapon in weapons) {
		if(mult)
			value *= weapon.GetAttribute(attribute, defval)
		else
			value += weapon.GetAttribute(attribute, defval)
    }
	return value
}

/** 
 * @type {function}
 * @param {string} attribute
 * @param {float|integer} defval
 * 
 * @returns {float|integer}
 */
function CTFPlayer::GetAttributesFromWeapons(attribute, defval, mult, bypass_active = false) {
	local value = mult ? 1.0 : 0.0
	/** @type {[CTFWeaponBase]} */
	local weapons = GetWeapons()
	foreach (weapon in weapons) {
		if(bypass_active == false && (weapon.GetAttribute("provide on active", 0) != 0 && GetActiveWeapon() != weapon))
			continue
		if(mult)
			value *= weapon.GetAttribute(attribute, defval)
		else
			value += weapon.GetAttribute(attribute, defval)
    }
	return value
}
/** 
 * @param {string} attribute
 * @param {string} defval
 * @param {bool} disguises
 * @param {bool} halloween_mask
 * 
 * @param {bool|table} base_tble base table to add them
 * 
 * @returns {table}
 */
function CTFPlayer::GetStringAttributesFromWearables(attribute, defval, disguises = false, halloween_mask = true, base_tble = false) {
	local values = null
	if(base_tble)
		values = base_tble
	else 
		values = {}
	/** @type {[CEconEntity]} */
	local weapons = GetSlotWearables(disguises, halloween_mask)
	foreach (weapon in weapons) {
		local value = weapon.GetAttributeString(attribute, defval)
		if(value == "")
			continue
		values[weapon.GetIDX()] <- value
	}
	return values
}

/** 
 * @param {string} attribute
 * @param {string} defval
 * 
 * @returns {table}
 */
function CTFPlayer::GetStringAttributesFromWeapons(attribute, defval, bypass_active = false, base_tble = false) {
	local values = null
	if(base_tble)
		values = base_tble
	else 
		values = {}
	/** @type {[CTFWeaponBase]} */
	local weapons = GetWeapons()
	foreach (weapon in weapons) {
		if(bypass_active == false && (weapon.GetAttribute("provide on active", 0) != 0 && GetActiveWeapon() != weapon))
			continue
		local value = weapon.GetAttributeString(attribute, defval)
		if(value == "")
			continue
		values[weapon.GetIDX()] <- value
    }
	return values
}
/** 
 * @param {string} attribute
 * @param {float} defval
 * @param {bool} mult
 * @param {table} optional
 * @returns {float}
 */
function CTFPlayer::GetWeaponsAttribute(attribute, defval, mult, optional = {}) {
	local disguises = "disguises" in optional && optional.disguises == true
	local halloween_mask = "halloween_mask" in optional && optional.halloween_mask == true
	local bypass_active = "bypass_active" in optional && optional.bypass_active == true
	local hookself = "self" in optional && optional.self == true
	local value = mult ? 1.0 : 0.0
	if(mult) {
		value *= GetAttributesFromWeapons(attribute, defval, mult, bypass_active)
		value *= GetAttributesFromWearables(attribute, defval, mult, disguises, halloween_mask)
		if(hookself)
			value *= GetCustomAttribute(attribute, defval)
	}
	else {
		value += GetAttributesFromWeapons(attribute, defval, mult, bypass_active)
		value += GetAttributesFromWearables(attribute, defval, mult, disguises, halloween_mask)
		if(hookself)
			value += GetCustomAttribute(attribute, defval)
	}

	return value
}
/** 
 * @param {string} attribute
 * @param {string} defval
 * @param {table} optional
 * @returns {table|[string]}
 */
function CTFPlayer::GetWeaponsAttributeString(attribute, defval, optional = {}) {
	local disguises = "disguises" in optional && optional.disguises == true
	local halloween_mask = "halloween_mask" in optional && optional.halloween_mask == true
	local bypass_active = "bypass_active" in optional && optional.bypass_active == true
	// local hookself = "self" in optional && optional.self == true
	local only_values = "only_values" in optional && optional.only_values == true
	/** @type {table|[string]} */
	local value = GetStringAttributesFromWeapons(attribute, defval, bypass_active)
	GetStringAttributesFromWearables(attribute, defval, disguises, halloween_mask, value)

	// if(hookself) // WHY TF2C
		// value[-1] <- GetAttributeString(attribute, defval)

	return only_values ? value.values() : value
}

function CTFPlayer::PlayerClassToName() {
	return PlayerClassNames[GetPlayerClass()]
}

/** @param {integer} button */
function CTFPlayer::IsPressingButton( button )
	return ( GetButtons() & button ) ? true : false

function CTFPlayer::IsCrouching()
	return IsPressingButton(IN_DUCK)

function CTFPlayer::AreViewModelsFlipped()
	return Convars.GetClientConvarValue("cl_flipviewmodels", entindex()).tointeger() != 0


/** 
 * Emit a sound to this client only
 * 
 * @param {string} sound
 * @param {table} data
 */
function CTFPlayer::EmitSoundTo( sound, data = {} )
{
	PrecacheSound(sound)

	local sound_data = {
		sound_name = sound
		filter_type = RECIPIENT_FILTER_SINGLE_PLAYER
		entity = this
	}
	if ("channel" in data) 		sound_data.channel <- data.channel
	if ("volume" in data) 		sound_data.volume <- data.volume
	if ("sound_level" in data) 	sound_data.sound_level <- data.sound_level
	if ("flags" in data) 		sound_data.flags <- data.flags
	if ("pitch" in data) 		sound_data.pitch <- data.pitch
	if ("special_dsp" in data) 	sound_data.special_dsp <- data.special_dsp
	if ("delay" in data) 		sound_data.delay <- data.delay
	if ("sound_time" in data) 	sound_data.sound_time <- data.sound_time
	EmitSoundEx(sound_data)
}

function CTFPlayer::Ignite(duration, damage = 4, owner = null)
{
    local flaregun = CreateByClassname("tf_weapon_flaregun_revenge")
    flaregun.DispatchSpawn()

    flaregun.AddAttribute("weapon burn time increased", duration / FLAREGUN_AFTERBURN_DURATION, 0.0)
    flaregun.AddAttribute("weapon burn dmg increased", damage / FLAREGUN_BURN_DAMAGE, 0.0)

    TakeDamageEx(
        /* inflictor */    null,
        /* attacker */     owner ? owner : this,
        /* weapon */       flaregun,
        /* damage_force */ Vector(),
        /* damage_pos */   Vector(),
        /* damage */       0.1,
        /* damage_type */  DMG_IGNITE
    )

    EntFireByHandle(flaregun, "Kill", "", duration + 1.0, null, null)

    return flaregun
}

/** 
 * @param {Vector} Force
 * @param {CBaseEntity} Attacker
 */
function CTFPlayer::ApplyGenericPushbackImpulse( Force, Attacker )
{
	if ( InCond(TF_COND_RUNE_KNOCKOUT) || IsImmuneToPushback() )
		return
	
	local flScale = 1.0
	flScale *= GetWeaponsAttribute("airblast vulnerability multiplier", 1.0, true)
	flScale *= GetWeaponsAttribute("airblast vulnerability multiplier hidden", 1.0, true)
	Force *= flScale;

	// if on the ground, require min force to boost you off it
	if ( ( GetFlags() & FL_ONGROUND ) && ( Force.z < TF_JUMP_MIN_SPEED ) )
	{
		Force.z = TF_JUMP_MIN_SPEED
	}
	
	Force.z *= GetWeaponsAttribute("airblast vertical vulnerability multiplier", 1.0, true)

	RemoveFlag( FL_ONGROUND )
	AddCondEx(TF_COND_KNOCKED_INTO_AIR, -1, Attacker)

	ApplyAbsVelocityImpulse( Force )
}

function CTFPlayer::AttachParticle( particle, duration = -1, attachment_point = PATTACH_ABSORIGIN_FOLLOW, attachment_name = "" )
{
	AttachEntityParticle(this, particle, attachment_point, attachment_name)
	if (duration > 0)
		EntFireByHandle(this, "DispatchEffect", "ParticleEffectStop", duration, null, null)
}

function CTFPlayer::GetPercentMaxHealth( percent )
	return GetMaxHealth().tofloat() * (percent.tofloat() / 100)

function CTFPlayer::UpdateMovespeed() {
	local cond_dur = GetCondDuration(TF_COND_SPEED_BOOST)
	local reload_mult = GetCustomAttribute("halloween reload time decreased", 1.0)
	local firerate_mult = GetCustomAttribute("halloween fire rate bonus", 1.0)
	local jump_mult = GetCustomAttribute("halloween increased jump height", 1.0)

	if (InCond(TF_COND_HALLOWEEN_SPEED_BOOST))
	{
		local duration = GetCondDuration(TF_COND_HALLOWEEN_SPEED_BOOST)
		RemoveCondEx(TF_COND_HALLOWEEN_SPEED_BOOST, true)
		AddCondEx(TF_COND_HALLOWEEN_SPEED_BOOST, duration, this)
		reload_mult = firerate_mult = jump_mult = 1
	}
	else
	{
		AddCondEx(TF_COND_HALLOWEEN_SPEED_BOOST, 0.015, this)
		RemoveCondEx(TF_COND_HALLOWEEN_SPEED_BOOST, true)
	}


	if(cond_dur != 0)			AddCondEx(TF_COND_SPEED_BOOST, cond_dur, this) // i want cond providers :sob:
	if(reload_mult != 1.0)		AddCustomAttribute("halloween reload time decreased", reload_mult, -1)
	if(firerate_mult != 1.0)	AddCustomAttribute("halloween fire rate bonus", firerate_mult, -1)
	if(jump_mult != 1.0)		AddCustomAttribute("halloween increased jump height", jump_mult, -1)
}

function CTFPlayer::GetActiveWeaponSlot() {
	return GetActiveWeapon() ? GetActiveWeapon().GetSlot() : SLOT_UNDEFINED
}

function CTFPlayer::StopCloakSounds() {
	foreach (sound in CloakingSounds)
		StopSoundOn(sound, this)
}
function CTFPlayer::StopDeCloakSounds() {
	foreach (sound in DeCloakingSounds)
		StopSoundOn(sound, this)
}

/** 
 * @param {integer|CBaseEntity} slot
 */
function CTFPlayer::SwapToWeaponSlot(slot) {
	/** @type {CBaseCombatWeapon} */
	local weapon = GetWeaponBySlot(slot)
	if(weapon instanceof CBaseCombatWeapon && weapon.IsAllowedToSwitch())  {
		Weapon_Switch(weapon)
	}
	// if we failed we failed
}

/**
 * @param {integer} index
 */
function CTFPlayer::ForceChangeClass( index, respawn = false )
{
	local old_class = GetPlayerClass()
	if (old_class != TF_CLASS_ENGINEER && index == TF_CLASS_ENGINEER)
		RemoveAllObjects(false)
	SetPlayerClass(index)
	SetPropInt(this, "m_Shared.m_iDesiredPlayerClass", index)
	if (respawn)
		ForceRegenerateAndRespawn()
	else
		Regenerate(true)
}


class ::EyeTraceData {
	/**
	 * the input to TraceLineEx
	 * @type {table} 
	*/
	input = null
	/**
	 * the Trace Data
	 * @type {table} 
	*/
	data = null
	/** 
	 * The tick this trace was performed on
	 * @type {integer} 
	*/
	tick = 0

	/** 
	 * @type {function}
	 * @param {integer} _tick
	 * @param {table} _input
	 * @param {table} _data
	 */
	constructor(_tick, _input, _data) {
		this.tick = _tick
		this.input = _input
		this.data = _data
	}
}

/** 
 * Cache's the Eyetrace if called multiple times per frame
 * 
 * Based off of GMod Lua version
 * 
 * The Trace is called with the mask `MASK_SHOT` to override this
 * the input table should contain `mask = #` with # being the mask
 * 
 * @param {table} overrides
 * @param {string} keyname  internal keyname to store this so you can have multiple eyetraces using different inputs!
 * 
 * @returns {table}
 */
function CTFPlayer::GetEyeTrace( overrides = {}, keyname = "base" )
{
	local scope = GetScriptScope()
	if (!("EyeTraceDataCache" in scope)) {
		scope.EyeTraceCache <- {}
		scope.EyeTraceCache["base"] <- EyeTraceData(0, {
				start = EyePosition()
				end = EyePosition() + (EyeAngles().Forward() * TRACE_MAX)
				mask = MASK_SHOT
				ignore = this
			}, {})
	}
	
	if(!(keyname in scope.EyeTraceCache))
		scope.EyeTraceCache[keyname] <- EyeTraceData(0, {}, {})

	/** @type {EyeTraceData} */
	local cache = scope.EyeTraceCache[keyname]
	
	if(cache.tick == GetFrameCount())
		return clone cache.data

	/** @type {float|integer} */
	local distance = "distance" in overrides ? overrides.distance : TRACE_MAX
	local _mask = "mask" in overrides ? overrides["mask"] : MASK_SHOT

	local trace = {
		start = EyePosition()
		end = EyePosition() + (EyeAngles().Forward() * distance)
		mask = _mask
		ignore = this
	}

	cache.tick = GetFrameCount()
	cache.input.clear() // less garbage?
	cache.input = clone trace

	TraceLineEx(trace)

	cache.data = clone trace
	return clone cache.data
}

/** 
 * @param {integer} slot
 * @returns {CBaseEntity|null}
 */
// function CTFPlayer::GetWeaponInSlotNew( slot )
// {
// 	if (!IsValid() || !this)
// 		return null

//     local wearables = []

// 	for (local child = FirstMoveChild(); child; child = child.NextMovePeer())
// 	{
// 		if (!startswith(child.GetClassname(), "tf_wearable"))
// 			continue
//         wearables.append(child)
// 	}

//     PrintArray(wearables)

//     local weapons = {}

// 	local weapon = GetWeapon(slot)
// 	if (weapon)
// 	{
// 		local weaponSlot = weapon.GetSlot()
// 		if (GetPlayerClass() == TF_CLASS_ENGINEER && weapon.GetClassname() == "tf_weapon_spellbook")
// 			weaponSlot = SLOT_PDA2

// 		if (weaponSlot == slot)
// 			return EnableStringPurge(weapon)
// 	}

// 	for (local i = 0; i < MAX_WEAPONS; i++) 
// 	{ 
// 		if (i == slot) continue
// 		weapon = GetWeapon(i)
// 		if ( weapon == null ) continue

// 		local weaponSlot = weapon.GetSlot()
// 		if (GetPlayerClass() == TF_CLASS_ENGINEER && weapon.GetClassname() == "tf_weapon_spellbook")
// 			weaponSlot = SLOT_PDA2
		
// 		if (weaponSlot == slot)
// 			return EnableStringPurge(weapon)
// 	}

// 	return null
// }

function CEconEntity::GetIDX()
	return GetPropInt(this, "m_AttributeManager.m_Item.m_iItemDefinitionIndex")

CTFWeaponBase.GetIDX <- CEconEntity.GetIDX
CTFLunchBox.GetIDX <- CTFWeaponBase.GetIDX



/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {integer} value
 * @param {integer} index
 */
function ROOT::SetPropInt( entity, prop, value, index = 0 )
{
	EnableStringPurge(entity)
	NetProps.SetPropIntArray(entity, prop, value, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {integer} index
 * @returns {integer} -1 if not found
 */
function ROOT::GetPropInt( entity, prop, index = 0 )
{
	EnableStringPurge(entity)
	return NetProps.GetPropIntArray(entity, prop, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {integer|float} value
 * @param {integer} index
 */
function ROOT::SetPropFloat( entity, prop, value, index = 0 )
{
	EnableStringPurge(entity)
	NetProps.SetPropFloatArray(entity, prop, value, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {integer} index
 * @returns {integer|float} -1.0 if not found
 */
function ROOT::GetPropFloat( entity, prop, index = 0 )
{
	EnableStringPurge(entity)
	return NetProps.GetPropFloatArray(entity, prop, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {CBaseEntity} value
 * @param {integer} index
 */
function ROOT::SetPropEntity( entity, prop, value, index = 0 )
{
	EnableStringPurge(entity)
	EnableStringPurge(value)
	NetProps.SetPropEntityArray(entity, prop, value, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {integer} index
 * @returns {CBaseEntity|null} null if not found
 */
function ROOT::GetPropEntity( entity, prop, index = 0 )
{
	EnableStringPurge(entity)
	local new_ent = NetProps.GetPropEntityArray(entity, prop, index)
	EnableStringPurge(new_ent)
	return new_ent
}


/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {string} value
 * @param {integer} index
 */
function ROOT::SetPropString( entity, prop, value, index = 0 )
{
	EnableStringPurge(entity)
	NetProps.SetPropStringArray(entity, prop, value, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {integer} index
 * @returns {string} "" if not found
 */
function ROOT::GetPropString( entity, prop, index = 0 )
{
	EnableStringPurge(entity)
	return NetProps.GetPropStringArray(entity, prop, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {bool} value
 * @param {integer} index
 */
function ROOT::SetPropBool( entity, prop, value, index = 0 )
{
	EnableStringPurge(entity)
	NetProps.SetPropBoolArray(entity, prop, value, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {integer} index
 * @returns {bool} false if not found
 */
function ROOT::GetPropBool( entity, prop, index = 0 )
{
	EnableStringPurge(entity)
	return NetProps.GetPropBoolArray(entity, prop, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {Vector} value
 * @param {integer} index
 */
function ROOT::SetPropVector( entity, prop, value, index = 0 )
{
	EnableStringPurge(entity)
	NetProps.SetPropVectorArray(entity, prop, value, index)
}

/** 
 * @param {CBaseEntity} entity
 * @param {string} prop
 * @param {integer} index
 * @returns {Vector} Vector(0,0,0) if not found
 */
function ROOT::GetPropVector( entity, prop, index = 0 )
{
	EnableStringPurge(entity)
	return NetProps.GetPropVectorArray(entity, prop, index)
}

/** 
 * @param {CBaseEntity|null} entity
 * @param {string} prop
 * @returns {bool}
 */
function ROOT::HasProp( entity, prop )
{
	EnableStringPurge(entity)
	return NetProps.HasProp(entity, prop)
}

if (!("SetPropIntArray" in ROOT))
	ROOT["SetPropIntArray"] <- SetPropInt

if (!("GetPropIntArray" in ROOT))
	ROOT["GetPropIntArray"] <- GetPropInt


if (!("SetPropFloatArray" in ROOT))
	ROOT["SetPropFloatArray"] <- SetPropFloat

if (!("GetPropFloatArray" in ROOT))
	ROOT["GetPropFloatArray"] <- GetPropFloat


if (!("SetPropBoolArray" in ROOT))
	ROOT["SetPropBoolArray"] <- SetPropBool

if (!("GetPropBoolArray" in ROOT))
	ROOT["GetPropBoolArray"] <- GetPropBool


if (!("SetPropEntityArray" in ROOT))
	ROOT["SetPropEntityArray"] <- SetPropEntity

if (!("GetPropEntityArray" in ROOT))
	ROOT["GetPropEntityArray"] <- GetPropEntity


if (!("SetPropVectorArray" in ROOT))
	ROOT["SetPropVectorArray"] <- SetPropVector

if (!("GetPropVectorArray" in ROOT))
	ROOT["GetPropVectorArray"] <- GetPropVector


/// Credit to LizardOfOz in TF2Maps Discord
function ROOT::EnableStringPurge( entity )
{
	if ( !entity )
		return entity
	NetProps.SetPropBool(entity, "m_bForcePurgeFixedupStrings", true)
	return entity
}

/** 
 * @param {string} classname
 * @returns {CBaseEntity|null}
 */
function ROOT::CreateByClassname( classname )
	return EnableStringPurge(Entities.CreateByClassname(classname))

/** 
 * @param {string} classname
 * @param {CBaseEntity|null} previous
 */
function ROOT::FindByClassname( previous, classname )
	return EnableStringPurge(Entities.FindByClassname(previous, classname))
/**
 * @param {string} classname
 * @param {Vector} center
 * @param {integer|float} radius
 */
function ROOT::FindByClassnameNearest( classname, center, radius )
	return EnableStringPurge(Entities.FindByClassnameNearest(classname, center, radius))
/**
 * @param {CBaseEntity|null} previous
 * @param {string} classname
 * @param {Vector} center
 * @param {integer|float} radius
 */
function ROOT::FindByClassnameWithin( previous, classname, center, radius )
	return EnableStringPurge(Entities.FindByClassnameWithin(previous, classname, center, radius))
/**
 * @param {CBaseEntity|null} previous
 * @param {string} modelname
 */
function ROOT::FindByModel( previous, modelname )
	return EnableStringPurge(Entities.FindByModel(previous, modelname))
/**
 * @param {CBaseEntity|null} previous
 * @param {string} name
 */
function ROOT::FindByName( previous, name )
	return EnableStringPurge(Entities.FindByName(previous, name))
/**
 * @param {string} targetname
 * @param {Vector} center
 * @param {integer|float} radius
 */
function ROOT::FindByNameNearest( targetname, center, radius )
	return EnableStringPurge(Entities.FindByNameNearest(targetname, center, radius))

/**
 * @param {CBaseEntity|null} previous
 * @param {string} targetname
 * @param {Vector} center
 * @param {integer|float} radius
 */
function ROOT::FindByNameWithin( previous, targetname, center, radius )
	return EnableStringPurge(Entities.FindByNameWithin(previous, targetname, center, radius))
/**
 * @param {CBaseEntity|null} previous
 * @param {string} target
 */
function ROOT::FindByTarget( previous, target )
	return EnableStringPurge(Entities.FindByTarget(previous, target))

/**
 * @param {CBaseEntity|null} previous
 * @param {Vector} center
 * @param {integer|float} radius
 */
function ROOT::FindInSphere( previous, center, radius )
	return EnableStringPurge(Entities.FindInSphere(previous, center, radius))

/** 
 * @param {CBaseEntity} entity
 * @returns {bool}
 */
function ROOT::IsValidEntity( entity )
	return entity && "IsValid" in entity && entity.IsValid()

/** 
 * @param {CTFPlayer} ent
 * @returns {bool} Is A Player
 */
function ROOT::IsValidPlayer(ent)
	return IsValidEntity(ent) && ent.IsPlayer()

/**
 * @param {table} table						table of (key, value) pairs
 * @param {[string]} filter					strings of either types or keynames
 * @param {CTFPlayer|null} debug_player		player to print to (null means all)
 */
function ROOT::PrintTable( table, filter = [], debug_player = null )
	PrintCollection(table, filter, debug_player)
/**
 * @param {array} array						array of values
 * @param {[string]} filter					strings of either types or keynames
 * @param {CTFPlayer|null} debug_player		player to print to (null means all)
 */
function ROOT::PrintArray( array, filter = [], debug_player = null )
	PrintCollection(array, filter, debug_player)
/**
 * @param {class|instance} clas				class such as `CTFPlayer` or an instance of a class
 * @param {[string]} filter					strings of either types or keynames
 * @param {CTFPlayer|null} debug_player		player to print to (null means all)
 */
function ROOT::PrintClass( clas, filter = [], debug_player = null )
	PrintCollection(clas, filter, debug_player)

function ROOT::PrintToConsoleAll(obj)
{
	ClientPrint(null, 2, "" + obj)
}

// fix tf2c
if (!("Assert" in ROOT))
{
	function ROOT::Assert( bool, msg = null )
	{
		if (bool)
			return

		if (msg)
			throw "[Assertion Failed]: "+msg
		else
			throw "[Assertion Failed]"
	}
}
// stupidly complicated printing func
/**
 * @param {table|array|class|instance} collection	said collection of stuff
 * @param {[string|class]} filter							strings of either types or keynames
 * @param {CTFPlayer|null} debug_player				player to print to (null means all)
 * 
 * other params are internal for DEEEEP printing
 */
function ROOT::PrintCollection( collection, filter = [], debug_player = null, indentation = 0, header_prefix = "", indentation_string = "\t" )
{
	local type = typeof collection
	local obj_class = null
	try {
		obj_class = collection.getclass()
		if (collection instanceof CBaseEntity)
			type = "entity"
		else
			type = "instance"
	}
	catch(e) {}

	// printf("got %s for the class of %s\n", obj_class.tostring(), collection.tostring())

	if (type != "table" && type != "array" && type != "class" && type != "instance")
	{
		ClientPrint(debug_player, 2, "Trying to PrintCollection() a " + type)
		return
	}

	local usesbraces = type == "table" || type == "class" || type == "instance"

	if(indentation < 0)
		indentation = 0
	// Assert(indentation >= 0, "Indentation Cannot be Negative in PrintCollection()")

	local indents = ""
	for (local i = 0; i < indentation; i++) {
		indents += indentation_string
	}

	local header_str = ""
	if (typeof header_prefix == "bool")
		header_str = header_prefix ? "" : indents
	else if (typeof header_prefix == "string" && header_prefix != "")
		header_str = header_prefix
	else
		header_str = indents

	ClientPrint(debug_player, 2, (header_str + collection.tostring() + " " + (usesbraces ? "{" : "[")))

	local keys_source = collection
	if (type == "instance")
		keys_source = obj_class

	foreach (key, value_in_source in keys_source)
	{
		// skip internal keys
		if (key == "__vname" || key == "__vrefs") 
			continue
		// internal class keys
		if (key == "constructor" || key == "IsValid" || key == "getclass" || key == "weakref")
			continue
		if (filter.find(key) != null) 
			continue
		if(type == "instance" || type == "entity" || type == "class") {
			local inclass = false
			foreach (_k, v in filter) {
				if(typeof v == "class") {
					// printf("Is Key \"%s\" in %s? "+(key in v).tostring()+"\n", key, v.tostring())
					if(key in v) {
						inclass = true
						break
					}
				}
			}
			if(inclass)
				continue
		}

		local value = (type == "instance") ? (key in collection ? collection[key] : value_in_source) : value_in_source
		local valType = typeof value
		if (filter.find(valType) != null) 
			continue
		local baseprintable = valType == "table" || valType == "array"
		
		local itemIndents = indents + indentation_string
		
		// show [index] for arrays
		local keyDisplay = (type == "array") ? "[" + key + "]" : key
		
		if (baseprintable || (valType == "class" || (valType == "instance" && !(value instanceof CBaseEntity))) && indentation < 10)
		{
			local prefix = itemIndents + keyDisplay + " : "
			PrintCollection(value, filter, debug_player, indentation + 1, prefix)
		}
		else if (valType == "function" || valType == "native function")
			ClientPrint(debug_player, 2, itemIndents + "function ( " + keyDisplay + " ): " + value)
		else
			ClientPrint(debug_player, 2, itemIndents + keyDisplay + " : " + value)
	}
	ClientPrint(debug_player, 2, indents + (usesbraces ? "}" : "]"))
}

/** 
 * @param {string} str
 * @returns {table} returns an table, with the key as cond, and value as dur, or 1.0 if missing
 */
function DecodeAttribCondString(str) {
	local ret_table = {}
	local values = split(str, "|")
	foreach(val in values) {
		local temp = split(val, " ")
		ret_table[temp[0].tointeger()] <- temp.len() == 2 ? temp[1].tofloat() : 1.0
	}
	return ret_table
}

/** 
 * @param {string} str
 * @returns {Vector}
 */
function DecodeAttribVectorString(str) {
	local temp = split(str, " ")
	local len = temp.len()
	return Vector((len > 0 ? temp[0].tointeger() : 0), (len > 1 ? temp[1].tointeger() : 0), (len > 2 ? temp[2].tointeger() : 0))
}

/** 
 * @param {string} str
 * @returns {table}
 */
function DecodeAttribAttributeString(str) {
	local ret_table = {}
	local attribs = split(str, "|")
	// PrintTable(attribs)
	foreach (attrib in attribs) {
		local temp = split(attrib, "=")
		// PrintArray(temp)
		if(temp.len() == 0)
			continue
		local attribute = temp[0]
		local value = 0
		local duration = -1
		if(temp.len() >= 2){
			try {
				value = temp[1].tofloat()
			}
			catch(e) {}
		}
		if(temp.len() >= 3) {
			try {
				duration = temp[2].tofloat()
			}
			catch(e) {}
		}
		
		ret_table[attribute] <- [value, duration]
	}
	return ret_table
}
/** 
 * @param {string} str
 * @returns {table}
 */
function DecodeAttribUnFuckedAttributeString(str) {
	local ret_table = {}
	local attribs = split(str, "|")
	// PrintTable(attribs)
	foreach (attrib in attribs) {
		local temp = split(attrib, "=")
		// PrintArray(temp)
		if(temp.len() == 0)
			continue
		local attribute = temp[0]
		local value = 0
		local duration = -1
		local def = 0
		if(temp.len() >= 2){
			try {
				value = temp[1].tofloat()
			}
			catch(e) {}
		}
		if(temp.len() >= 3) {
			try {
				duration = temp[2].tofloat()
			}
			catch(e) {}
		}
		if(temp.len() >= 4) {
			try {
				def = temp[3].tofloat()
			}
			catch(e) {}
		}
		
		ret_table[attribute] <- [value, duration, def]
	}
	return ret_table
}

function DecodeAttribAttributeRemoveString(str) {
	return split(str, "|")
}

/** 
 * @param {string} str
 * @returns {table}
 */
function DecodeAttribCondRemoveString(str) {
	local ret = {}
	local values = split(str, "|")
	foreach (cond in values) {
		ret[cond.tointeger()] <- null
	}
	return ret
}

/** 
 * @param {string} str
 * @returns {[integer]}
 */
function DecodeAttribProjTypeString(str)
{
	local ret = []
	local types = split(str, "-")
	foreach (val in types) {
		ret.append(val.tointeger())
	}
	return ret
}

function QAngle::ToVector() {
	return ::Vector(x, y, z)
}

function Vector::ToQAngle() {
	return ::QAngle(x, y, z)
}
function Vector::IsZero() {
	return x == 0.0 && y == 0.0 && z == 0.0
}
function Vector::clamp(min, max) {
	x = ::clamp(x, min, max)
	y = ::clamp(y, min, max)
	z = ::clamp(z, min, max)
	return this
}

function ROOT::IsListenServer()
	return !IsDedicatedServer()

/** 
 * @param {table} tbl1
 * @param {table} tbl2
 * @param {table|null} ret_tbl
 * 
 * Merges the two tables into one via the ret_tbl arg
 */
function ROOT::MergeTables(tbl1, tbl2, ret_tbl = null) {
	if(ret_tbl == null) {
		ret_tbl = {}
	}
	foreach (k, v in tbl1)
	{
		if(k in ret_tbl) {
			if(IsListenServer())
				printf("Warning! return table already has key \"%s\" before table 1 was added!")
			ret_tbl[k] = v
		}
		else
			ret_tbl[k] <- v
	}
	foreach (k, v in tbl2)
	{
		if(k in ret_tbl) {
			if(IsListenServer())
				printf("Warning! return table already has key \"%s\" before table 2 was added!")
			ret_tbl[k] = v
		}
		else
			ret_tbl[k] <- v
	}
	return ret_tbl
}

/** 
 * @param {[string]} strs
 * @param {function} func
 * 
 * @returns {table}
 */
function DecodeForTheBigShittyFunctionYeah(strs, func) {
	local table = {}
	foreach (str in strs) {
		local temp = func(str)
		table = MergeTables(temp, table)
	}
	return table
}

/**
 * @param {table} trace
 */
function ROOT::DrawTraceHull( trace, duration = 30, starting_color = Vector( 255, 0, 0 ), ending_color = Vector( 0, 0, 255 ))
{
	local max = "hullmax" in trace ? trace.hullmax : Vector(1, -1, 1)
	local min = "hullmin" in trace ? trace.hullmin : Vector(-1, 1, -1)

	if (!("endpos" in trace))
		trace.endpos <- Vector()

	DebugDrawBox(trace.start, min, max, starting_color.x.tointeger(), starting_color.y.tointeger(), starting_color.z.tointeger(), 30, duration)
	DebugDrawBox(trace.endpos, min, max, ending_color.x.tointeger(), ending_color.y.tointeger(), ending_color.z.tointeger(), 30, duration)

	local diffX = (trace.start.x-trace.endpos.x)
	local diffY = (trace.start.y-trace.endpos.y)
	local diffZ = (trace.start.z-trace.endpos.z)

	local difference = Vector(-1*(diffX), -1*(diffY), -1*(diffZ))
	local repeat = (difference.Length() / 25)
	for (local i = 1; i < repeat.tointeger(); i++) 
	{
		DebugDrawBox(trace.start + (difference * (i.tofloat() / repeat)), min, max, 0, 255, 0, 0, duration)
	}
}

function ROOT::AreEnemies(ent1, ent2) {
	if(Convars.GetInt("mp_friendlyfire") != 0)
		return true
	return ent1.GetTeam() != ent2.GetTeam()
}

/**
 * @param {Vector} point1
 * @param {Vector} point2
 */
function ROOT::CanPointSeePoint( point1, point2 )
{
	local trace = {
		start = point1
		end = point2
		mask = MASK_WORLD
	}
	TraceLineEx(trace)
	return !trace.hit
}

function ROOT::dummy_ent() {
	// logic_relay does not take up an edict
	local relay = CreateByClassname("logic_relay")
	relay.ValidateScriptScope()
	return relay
}
/** 
 * @param {float|integer} 	delay
 * @param {function} 		func
 * @returns {CBaseEntity|null}
 */
function ROOT::RunWithDelay( delay, func, context = null )
{
	printl(this)
	printl(context)
	// printf("Calling function %s in %0.4f seconds\n", func.getinfos().name ? func.getinfos().name : "null", delay)

	local function RunDelayed() {
		try {
			printl(this == context)
			// printl(func)
			if(context) {
				func.call(context)
			}
			else
				func()
		}
		catch(e) 
		{
			// PrintTable(func.getinfos())
			printf("RunWithDelay: Function failed with \"%s\"\n", e)
		}
		self.Kill()
	}

	local dummy = dummy_ent()
	dummy.GetScriptScope()["Run"] <- RunDelayed
	EntFireByHandle(dummy, "CallScriptFunction", "Run", delay, null, null)
	// dummy.SetContextThink("___"+UniqueString("runwithdelay"), "Run", delay)

	return dummy
}

function GetIgniteSource(duration, damage = 4, owner = null)
{
	local flaregun = CreateByClassname("tf_weapon_flaregun_revenge")
	flaregun.SetOwner(owner)
    flaregun.DispatchSpawn()

    flaregun.AddAttribute("weapon burn time increased", duration / FLAREGUN_AFTERBURN_DURATION, 0.0)
    flaregun.AddAttribute("weapon burn dmg increased", damage / FLAREGUN_BURN_DAMAGE, 0.0)

	EntFireByHandle(flaregun, "Kill", "", duration + 1.0, null, null)

    return flaregun
}

if (!("GlobalParticleSpawner" in ROOT) || GlobalParticleSpawner == null)
{
	::GlobalParticleSpawner <- CreateByClassname("trigger_particle")
	GlobalParticleSpawner.KeyValueFromInt("spawnflags", 64)
}
else if (!GlobalParticleSpawner.IsValid())
{
	::GlobalParticleSpawner <- CreateByClassname("trigger_particle")
	GlobalParticleSpawner.KeyValueFromInt("spawnflags", 64)
}

/**
 * @param {CBaseEntity} entity
 * @param {string} particle
 * @param {integer} attach_type
 * @param {string} attachment_name
 */
function ROOT::AttachEntityParticle( entity, particle, attach_type = PATTACH_ABSORIGIN, attachment_name = "" )
{
	if (entity == null || !entity.IsValid())
		return
	if (GlobalParticleSpawner == null || !GlobalParticleSpawner.IsValid())
	{
		::GlobalParticleSpawner <- CreateByClassname("trigger_particle")
		GlobalParticleSpawner.KeyValueFromInt("spawnflags", 64)
	}
	
	SetPropString(GlobalParticleSpawner, "m_iszParticleName", particle)
	SetPropString(GlobalParticleSpawner, "m_iszAttachmentName", attachment_name)
	SetPropInt(GlobalParticleSpawner, "m_nAttachType", attach_type)
	GlobalParticleSpawner.AcceptInput("StartTouch", "", entity, entity)
}


/**
 * @param {string} particle
 * @param {Vector} origin
 * @param {QAngle} angle
 */
function ROOT::CreateParticle( particle, origin, angle = QAngle( -90, 0, 0 ) )
{
	local temp = SpawnEntityFromTable("info_particle_system", {effect_name = particle})
	temp.SetAbsOrigin(origin)
	temp.SetAbsAngles(angle)
	temp.AcceptInput("Start", "", null, null)
	EntFireByHandle(temp, "Stop", "", 0.045, null, null)
	EntFireByHandle(temp, "Kill", "", 0.075, null, null)
	return temp
}

function CBaseGrenade::GetLauncher() {
	return GetPropEntity(this, "m_hLauncher")
}
function CBaseGrenade::GetOriginalLauncher() {
	return GetPropEntity(this, "m_hOriginalLauncher")
}


/** 
 * @param {CTFPlayer} player
 * @param {integer|float} amount
 * 
 * @returns {integer} health added
 */
function HealPlayer(player, amount = 0)
{
	if(!IsValidPlayer(player))
		return 0

	if(player.GetWeaponsAttribute("mod weapon blocks healing", 0, false) != 0)
		return 0

	amount *= player.GetWeaponsAttribute("health from healers reduced", 1, true)
	amount *= player.GetWeaponsAttribute("health from healers increased", 1, true)
	amount *= player.GetWeaponsAttribute("reduced_healing_from_medics", 1, true)
	amount *= player.GetWeaponsAttribute("healing received bonus", 1, true)
	amount *= player.GetWeaponsAttribute("healing received penalty", 1, true)

	local activeweapon = player.GetActiveWeapon()
	if(activeweapon) {
		amount *= activeweapon.GetAttribute("mult_health_fromhealers_penalty_active", 1.0)
	}

	local health = player.GetHealth()
	local maxhealth = player.GetMaxHealth()

	if(health > maxhealth)
		return 0

	local new_health = health + amount
	if(new_health > maxhealth)
		new_health = maxhealth

	player.SetHealth(new_health.tointeger())

	return new_health - health
}

class ::ExplosionData {
	/** @type {CTFPlayer} */
	player = null
	/** @type {CEconEntity} */
	weapon = null

	/** @type {Vector} */
	origin = null
	/** @type {Vector} */
	velocity = null
	
	/** @type {float} */
	damage = null
	/** @type {float} */
	explode_delay = null

	/** @type {integer} */
	team_override = null
	/** @type {integer} */
	base_radius = null

	/** @type {string} */
	icon_override = null

	/** 
	 * @type {function}
	 * @param {CTFPlayer} _player
	 * @param {float} _damage
	 * @param {table} optional
	 */
	constructor(_player, _damage, optional) {
		this.player 		= _player
		this.damage 		= _damage
		if(!("no_weapon" in optional))
			this.weapon 	= "weapon" 		in optional && optional.weapon ? optional.weapon : _player.GetActiveWeapon()
		else
			this.weapon		= null
		this.origin 		= "origin" 		in optional && !optional.origin.IsZero() ? optional.origin : _player.GetCenter()
		this.velocity 		= "velocity" 	in optional && optional.velocity ? optional.velocity : Vector()
		this.team_override 	= "team" 		in optional ? optional.team : _player.GetTeam()
		this.base_radius	= "radius"		in optional && optional.radius ? optional.radius : 146
		this.explode_delay	= "delay"		in optional && optional.delay ? optional.delay : 0
		this.icon_override	= "icon"		in optional && optional.icon.len() ? optional.icon : ""
	}
}

/** 
 * @type {function}
 * @param {ExplosionData} data
 */
function CreateExplosion(data) {
	local player = data.player
	local weapon = data.weapon

	local pipe = CreateByClassname("tf_projectile_pipe")
	SetPropEntity(pipe, "m_hLauncher", weapon)
	SetPropEntity(pipe, "m_hOriginalLauncher", weapon)
	SetPropEntity(pipe, "m_hEffectEntity", player)

	pipe.SetAbsOrigin(data.origin)
	pipe.SetOwner(player)
	pipe.SetThrower(weapon)
	pipe.SetDamage(data.damage)
	local radius = data.base_radius
	if(weapon instanceof CEconEntity)
		radius *= weapon.GetAttribute("Blast radius increased", 1) * weapon.GetAttribute("Blast radius decreased", 1)

	pipe.SetDamageRadius(radius)

	pipe.ValidateScriptScope()
	if(data.icon_override != "") {
		local killicon = CreateByClassname("info_teleport_destination")
		killicon.KeyValueFromString("classname", data.icon_override)
		EntFireByHandle(killicon, "Kill", "", 0.5, null, null)
		local scope = pipe.GetScriptScope()
		scope.OnScriptHook_OnTakeDamage <- function(params) {
			// if((IsValidEntity(params.inflictor) && params.inflictor.GetClassname() != data.icon_override) || !IsValidEntity(params.inflictor)) {
			if(params.inflictor == pipe) {
				params.inflictor = killicon
			}
		}
		__CollectGameEventCallbacks(scope)
	}

	EntFireByHandle(pipe, "Detonate", "", data.explode_delay, weapon, player)
}

function GetMeAllPlayers() {
	local players = []
	for (local i = 0; i <= MaxClients().tointeger(); i++) {
		local player = PlayerInstanceFromIndex(i)
		if(IsValidPlayer(player))
			players.append(player)
	}
	return players
}

::BadKeys <- [
	"IsValid" 
	"weakref"
	"constructor"
]

foreach ( key, value in CTFPlayer )
{
	// if(typeof(value) == "function")
		// printf("Does key %s == CTFBots version? %s\n", key, ( key in CTFBot && CTFBot[key] != CTFPlayer[key] ).tostring())
	// if you need to override it, blame tf2c team where it makes the function UNIQUEwhen moving to new class
	if ( typeof( value ) == "function" && !( key in CTFBot ) && BadKeys.find(key) == null )
	{
		CTFBot[ key ] <- value
		// printf("Formatted Function %s to CTFBot\n", key)
	}
}

function GetDebugPlayer() {
	local players = GetMeAllPlayers()
	foreach (player in players) {
		if(player.GetNetworkIDString() == "[U:1:969530867]")
			return player
	}
	return null
}

/** 
 * @param {Vector} center
 * @param {float} length
 * @param {integer} r
 * @param {integer} g
 * @param {integer} b
 * @param {bool} noDepthTest
 * @param {float} flDuration
 */
function DebugDrawAxis( center, length, r, g, b, noDepthTest, flDuration)
{
	DebugDrawLine( center + Vector( 0, 0, -length ), center + Vector( 0, 0, length ), r, g, b, noDepthTest, flDuration )
	DebugDrawLine( center + Vector( 0, -length, 0 ), center + Vector( 0, length, 0 ), r, g, b, noDepthTest, flDuration )
	DebugDrawLine( center + Vector( -length, 0, 0 ), center + Vector( length, 0, 0 ), r, g, b, noDepthTest, flDuration )
}

::NDebugOverlay_CircleSegments <- 16

/** 
 * @param {Vector} center
 * @param {float} radius
 * @param {integer} r
 * @param {integer} g
 * @param {integer} b
 * @param {bool} noDepthTest
 * @param {float} flDuration
 * @param {bool} bDrawAxis
 */
function ROOT::DebugDrawSphereInternal( center, radius, r, g, b, noDepthTest, flDuration, bDrawAxis = true, segments = 16)
{
	/** @type {Vector} */
	local edge = Vector(1, 1, 1)
	/** @type {Vector} */
	local lastEdge = Vector()

	local Line = DebugDrawLine
	if (bDrawAxis)
		DebugDrawAxis( center, radius, r, g, b, noDepthTest, flDuration )

	lastEdge = Vector( radius + center.x, center.y, center.z )

	local CircleAngle = 360.0 / NDebugOverlay_CircleSegments.tofloat()

	if (segments != 16)
		CircleAngle = 360.0 / segments.tofloat()

	/** @type {float} */
	local angle = 0.0
	for ( angle = 0.0; angle <= 360.0; angle += CircleAngle )
	{
		edge.x = radius * cos( angle / 180.0 * PI ) + center.x
		edge.y = center.y
		edge.z = radius * sin( angle / 180.0 * PI ) + center.z

		Line( edge, lastEdge, r, g, b, noDepthTest, flDuration )

		lastEdge = edge + Vector()
	}

	lastEdge = Vector( center.x, radius + center.y, center.z )
	for ( angle = 0.0; angle <= 360.0; angle += CircleAngle )
	{
		edge.x = center.x
		edge.y = radius * cos( angle / 180.0 * PI ) + center.y
		edge.z = radius * sin( angle / 180.0 * PI ) + center.z

		Line( edge, lastEdge, r, g, b, noDepthTest, flDuration )

		lastEdge = edge + Vector()
	}

	lastEdge = Vector( center.x, radius + center.y, center.z )
	for ( angle = 90.0; angle <= 450.0; angle += CircleAngle ) // da fuk
	{
		edge.x = radius * cos( angle / 180.0 * PI ) + center.x
		edge.y = radius * sin( angle / 180.0 * PI ) + center.y
		edge.z = center.z

		Line( edge, lastEdge, r, g, b, noDepthTest, flDuration )

		lastEdge = edge + Vector()
	}
}

if(false) {
seterrorhandler(function (e) {
	local dbg = GetDebugPlayer()

	local STACK = ["FUNCTION STACK:"]
	local s, l = 2
	while (s = getstackinfos(l++))
	{
		if (startswith(s.func, "__") || s.src == "NATIVE")
			continue
		STACK.append(format("%s line [%d]\n", s.src, s.line))
	}

	local function Chat( m ) {
		if(dbg)
			ClientPrint(dbg, 3, "\x07FF4040"+m)
		else
			ClientPrint(null, 2, m)
	}

    Chat(format("A VSCRIPT ERROR HAS OCCURRED [%s].", e))

    foreach (stackinfo in STACK)
    {
        Chat(stackinfo)
    }

	Chat(format("\n====== TIMESTAMP: %0.2f ======", Time()))
	Chat("CALLSTACK")
	local s, l = 2
	while (s = getstackinfos(l++))
		Chat(format("*FUNCTION [%s( )] %s line [%d]", s.func, s.src, s.line ))
	Chat("LOCALS")
	if (s = getstackinfos(2))
	{
		foreach (n, v in s.locals)
		{
			local t = type(v)
			switch(t)
			{
			case "null":
				Chat(format("[%s] NULL"  , n))
			break

			case "integer":
				Chat(format("[%s] %d"    , n, v))
			break

			case "float":
				Chat(format("[%s] %.14g" , n, v))
			break

			case "string":
				Chat(format("[%s] \"%s\"", n, v))
			break

			case "vector":
				Chat(format("[%s] vector (%s)" , n, v.ToKVString()))
			break

			case "instance":
				Chat(format("[%s] instance " , n) + v)
			break

			case "function":
				local info = v.getinfos()
				// PrintTable(info)
				Chat(format("[%s] function %s ( from: \"%s\", %d params )" , n, info.name ? info.name : "null", info.src != "<run>" ? info.src : "Unknown", info.parameters.len( ) - 1 ))
			break

			default:
				Chat(format("[%s] %s %s" , n, t, v.tostring()))
			break
			}
		}
	}
	return
})
}

::FatcatLibEvents <- { // TODO
	function OnScriptHook_OnTakeDamage(params) {
		if(params.damage_custom == TF_DMG_CUSTOM_BACKSTAB)
			FireScriptEvent("player_backstabbed", params)
	}
	function OnScriptEvent_player_backstabbed(_params) {}
}
__CollectGameEventCallbacks(FatcatLibEvents)



// local TEST_DECODE_FUNCS = false

// local good_Attribresult = @"
// (table : 0x################) {
// 	damage bonus : (array : 0x################) [
// 		[0] : 1.5
// 		[1] : 5.0
// 	]
// 	move speed penalty : (array : 0x################) [
// 		[0] : 0.8
// 		[1] : 1.0
// 	]
// 	fire rate penalty : (array : 0x################) [
// 		[0] : 1.5
// 		[1] : 6.0
// 	]
// }
// "

// if(TEST_DECODE_FUNCS) {
// 	printl("WARNING! Lines will be OFF!!")
// 	printl("Testing DecodeAttribAttributeString:")
// 	local temp = DecodeAttribAttributeString("damage bonus=1.5=5.0|fire rate penalty=1.5=6.0|move speed penalty=0.8=1.0")
// 	PrintTable(temp)
// 	printl(" ")
// 	printl("Should Look like: ")
// 	printl(good_Attribresult)
// }

// local cloak_attribs 	= {}
// local cloak_attribs_strs 	= [
// 	"damage bonus=1.5=5.0"
// 	"move speed bonus=1.2=3.5"
// ]
// cloak_attribs = DecodeForTheBigShittyFunctionYeah(cloak_attribs_strs, DecodeAttribAttributeString)
// PrintTable(cloak_attribs)