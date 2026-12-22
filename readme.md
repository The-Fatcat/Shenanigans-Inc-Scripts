# License

This repo is licensed under the GPL V3 License - see the [LICENSE](LICENSE) file for details.

So Please, if using any of these scripts, just give credit. . . 
something simple like this in the description

```js
Vscript by: 'TheFatcat'
```


# Hai :3

These are all the VScripts i have made for Shenanigans-Inc

i might update these when i update my scripts on there ❤️

> <sub>blame github for terrible indention!</sub>

## Custom Attribute Scripts
> [!IMPORTANT]  
> EVERY script requires `fatcat_lib.nut`

None of my scripts were built with 4 team support in mind

They **SHOULD** for the most part still work

<br>
<sub>Feel free to make a github issue if somethings missing from here :)</sub>


### baseball_attribs.nut
- A bunch of attributes for baseball related stuff
```ts
//	Attribute Name					: default value
	// Model of Baseball (effects hitbox) (auto-precached)
	"ball model"					: ""
	// Model scale of model (does not effect hitbox)
	"ball model scale"				: 1
	// Skin of model
	"ball skin" 					: -1
	// Color Tint of Model
	"ball color"					: "255 255 255"
	// Sound when launching a ball
	"ball launch sound"				: ""
	// Sound when hitting a player
	"ball hit sound"				: ""

	// physics
	// Speed of ball
	"ball speed mult"				: 1
	// Gravity mult of ball
	"ball gravity mult"				: 1
	// Lauching angle from cursor (may not be great)
	"ball launch angle"				: "-5 0 0"
	// Offset from the players eyes where the ball spawns (NON FUNCTIONAL FOR NOW)
	"ball launch offset"			: "32 0 -25"
	// maximum lifetime of the ball
	"ball lifetime"					: -1
	// Hitbox scale of ball
	"ball hitbox size mult" 		: 1
	// Maximum bounces the ball can make with objects before despawning
	// anything = (players, buildings, world, [anything it collides with])
	"ball max bounces"				: 0

	// Damage of ball on hit
	"ball damage"					: 15
	// Heal owner on ball hit
	"ball heal on hit"				: 0	
	// dont apply a stun when hit
	"ball no stun"					: 0	
	// Kill icon override
	"ball kill icon"				: "" // defaults to "ball"


	// these attribute ones use the format
	// "attribute name=value=duration|"
	// where `=` is the seperator, and `|` is to separate attributes
	// leaving duration blank will result in infinite duration
	// leaving value blank results in a value of 0

	// Attributes applied to Teammates on hit
	"ball hit teammate attribute"   : ""
	// Attributes applied to Enemies on hit
	"ball hit enemy attribute"  	: ""


	// these attributes use the format
	// "condnumber duration|"
	// where ` ` is the seperator, and `|` is to separate conditions

	// Apply conds to Teammates when hitting
	"ball hit teammate cond"		: ""
	// Apply conds to self when hitting teammates
	"ball hit teammate self cond"   : ""
	// Apply conds to Enemies when hitting
	"ball hit enemy cond"			: ""
	// Apply conds to self when hitting enemies
	"ball hit enemy self cond"  	: ""
	

	// Radius of explosion when ball dies
	"ball explodes"					: 0
	// How much damage the explosion deals (has radius falloff)
	"ball explosion damage"			: 0
	// explosion should always gib (might not work)
	"ball explosion always gib"		: false //(0)
```

### bomb_healths.nut
- Attributes to give Mirv's and Sticky's health instead of instantly dying
```js
//	Attribute Name	: default value
	"sticky health" : 0
	"mirv health"	: 0
```

### corrosion.nut
- Customizable DoT effect
```js
//	Attribute Name					: default value
	// apply corrosion on all hits
	"corrosion on hit"				: false // (0)
	// apply corrosion on all crit hits
	"corrosion on crit"				: false // (0)

	// how long between damage ticks
	"corrosion tick duration"		: 1.0
	// % of enemies max health do deal
	"corrosion damage percent"		: 1.0
	// base damage per tick
	"corrosion damage add"			: 10.0
	// Feature needs to be fixed!
	// Drop a puddle that applies the same corrosion
	// to enemies who walk into it
	"corrosion drop puddle"			: false // (0)
	// If this corrosion is supposed to be removed from health kits
	"corrosion remove from kits"	: false // (0)

```

### emp_disruptor2.nut
- Throwable sapper that stuns buildings in a radius
- - Warning: this is pretty hardcoded (there is a config in script)
```js
//	Attribute Name				: default value
	// Actualy enable the use
	"emp sapper"				: false // (0)
	// radius to stun buildings
	"emp sapper radius"			: 512 // (massive)
	// how long to live after being thrown
	"emp sapper lifetime"		: 30.0
	// multiplier for throw distance
	"emp sapper throw distance"	: 1.0
```

### explode_backstabber.nut
- Get revenge on those damned spies by creating an explosion when you get backstabbed!
- - Applies attributes from weapon that has the attribute
- - i.e. explosion radius
```js
//	Attribute Name						: default value
	// how much dmg the explosion deals
	"explode when backstabbed"			: 0
	// dont hook the weapon that has above
	"explode when backstabbed no wep"	: false // (0)
```

### flame_sentry.nut
- Custom flamethrower sentry
> [!IMPORTANT]
> Requires `trace_filter.nut`
> Requires Custom PCF! `flame_sentry.pcf`
- - Has limited range! use `engy sentry radius increased` with `0.585`
- - might be adjustible in the future
```js
//	Attribute Name			: default value
	// toggle if sentry is flamethrower
	"Flamethrower sentry"	: false // (0)
```

### following_projectiles.nut
- Allow projectiles to home into your cursor
```js
//	Attribute Name										: default value
	// home for this weapon
	"projectiles follow crosshair"						: false // (0) 
	// Wearables only! always allow homing
	"projectiles always follow crosshair"				: false // (0)
	
	// Disable all sounds
	"projectiles follow crosshair no sound"				: false // (0)
	// Disable the visual laser dot
	"projectiles follow crosshair no dot"				: false // (0)

	// Minimum turning angle
	"projectiles follow crosshair min angle"			: 9.0
	// Maximum turning angle
	"projectiles follow crosshair max angle"			: 45.0

	// Maximum angle before disabling tracking
	"projectiles follow crosshair max turn angle"		: 181.0
	// UNIMPLEMENTED!
	// supposed to slow projectile down / limit maximum angle if past
	// idk im braindead and forgot what to do here
	"projectiles follow crosshair max turn angle speed"	: 0

	// Minimum following speed
	"projectiles follow crosshair min speed"			: 100.0
	// Maximum following speed
	"projectiles follow crosshair max speed"			: 10000.0

	// Time before newly spawned projectiles can home
	"projectiles follow crosshair start time"			: 0.1

	// Values are from `override projectile type` seperated by `-`
	// "value" "2-12" would be all rockets
	// for base rockets: 2
	// for any arrow related: 8
	// for cow mangler: 12
	"allowed crosshair homing projectiles"				: "2"

	// unlock sound path (auto precaches)
	"projectiles follow crosshair unlock sound"			: ""
	// lock on sound path (auto precaches)
	"projectiles follow crosshair lock sound"			: ""
```

### lunchbox_consume_attributes.nut
- A few attributes for when you use lunchbox items
```js
//	Attribute Name					: default value
	// tf2c's version in this to fix errors
	"mod ignite on eat"				: 0

	// uses the format
	// "attribute name=value=duration|"
	// where `=` is the seperator, and `|` is to separate attributes
	// leaving duration blank will result in infinite duration
	// leaving value blank results in a value of 0
	"apply attributes on consume"	: ""


	// uses the format
	// "condnumber duration|"
	// where ` ` is the seperator, and `|` is to separate conditions
	"apply conds on consume"		: ""
```

### macro_attributes.nut
- A LOT of attributes <sub>(this was called micro before lol)</sub>
- - Also adds QOL feature like being able to see ball recharge time from `mod launches balls`
```js
//	Attribute Name						: default value
	// ALL ATTRIBUTE RELATED ATTRIBUTES HERE!

	// use the following format
	// "attribute name=value=duration|"
	// where `=`(equals) is the seperator, and `|`(vertical pipe) is to separate attributes
	// leaving duration blank will result in infinite duration
	// leaving value blank results in a value of 0


	// ALL CONDITION RELATED ATTRIBUTES HERE!

	// use the following format
	// "condnumber duration|"
	// where ` `(space) is the seperator, and `|`(vertical pipe) is to separate conditions


	// Buttons to disable while active (or always on wearables)
	// value is bit flags from
	// https://developer.valvesoftware.com/wiki/Team_Fortress_2/Scripting/Script_Functions/Constants#FButtons
	"disable buttons"					: 0
	// Ignored by sentry guns while active (or always on wearables)
	"ignored by sentrys while active"	: false // (0)
	// Use a Team Color outline while active (or always on wearables)
	"outline while active"				: false // (0)

	// Apply Attributes when you taunt
	"add attributes on taunt"			: ""
	// Remove version of above
	"remove attributes on taunt"		: ""

	// Apply Conditons when you taunt
	"add conds on taunt"				: ""
	// Remove version of above
	"remove conds on taunt"				: ""

	// Number of kills you have to get to grant taunt stuff
	"taunt stuff requires kills"		: 0

	// deal mini-crits while rocket jumping
	"minicrit while rocket jumping"		: false // (0)
	// un-hook grappling hook victim `value` seconds after hook
	"unhook from victim time"			: -2 // allows 0
	// delay the next attack by this (-2 does nothing use -1 for instant)
	"unhook from victim next attack"	: -2
	
	// better version of sentry resistance that works 
	// against sentrys shooting other projectiles
	"dmg from sentry reduced"			: 1.0

	// Fully stun hit target for `value` seconds 
	// (i think minimum time is ~0.5s due to animation)
	"full stun on hit"					: -1 // allows 0

	// Disguise as the victims class on kill (only same class, not likely same player)
	"disguise on kill"					: false // (0)

	// Forces victim (to attempt) to swap to this weapon slot 
	"force slot on hit"					: -1 // 0 is primary, 1 is secondary, 2 is melee and so on . . 

	// downgrade's tranq crits into mini-crits
	"no full crit against tranq"		: false // (0)

	// Set Shove damage (wacky fix moment)
	"shove damage"						: 1 // 1 is the normal ammount lol

	// Makes vicim take crits for `value` seconds (new sources override it i think, i forgor)
	// All Hits
	"apply mark for crits on hit"		: 0
	// On Backstab
	"apply mark for crits on backstab"	: 0
	// On Headshot
	"apply mark for crits on headshot"	: 0

	// Stupid Custom Shove (BAD BAD BAD, DO NOT USE)
	// format is `recharge_time hit_delay`
	"custom shove"						: ""

	// THESE CLOAK ATTRIBUTES ARE SPECIAL :)
	// CAUSE I FOUND AN ISSUE WITH IT. . . 
	// (might move apply this fix to all of them idk)

	// use the following format
	// "attribute name=value=duration=def_value|"
	// where `=`(equals) is the seperator, and `|`(vertical pipe) is to separate attributes
	// leaving duration blank will result in infinite duration
	// leaving value blank results in a value of 0
	// leaving def_value blank results in 0

	// Add Attributes when Cloaking (gets removed when decloaking)
	"add attributes from cloaking"		: ""
	// Remove Attributes when Cloaking
	"remove attributes from cloaking"	: ""

	// Apply conditions when cloaking
	"add conds from cloaking"			: ""
	// Remove conditions when cloaking
	"remove conds from cloaking"		: ""

	// Add Attributes when De-cloaking (gets removed when cloaking)
	"add attributes from decloaking"	: ""
	// Remove Attributes when Decloaking 
	"remove attributes from decloaking"	: ""

	// Apply conditions when cloaking
	"add conds from decloaking"			: ""
	// Remove conditions when cloaking
	"remove conds from decloaking"		: ""

	// Sound script to replace the decloak sound
	// if on weapons you can hold, only change sound when they
	// are your active weapon
	// wearable weapons will always change the sound
	// (this can stack for multiple sounds on decloak)
	"replace decloak sound"				: ""
	// same as above but for cloaking
	"replace cloak sound"				: ""
```

### melee_heal.nut
- Heal your allies on hit
> [!IMPORTANT]
> Requires `melee_smacks.nut`
```js
//	Attribute Name				: default value
	// Amount to heal per hit
	"melee heal allies on hit"	: 0
```

### robot_voice.nut
- Use Robot Voicelines instead of your flimsy vocal cords
```js
//	Attribute Name		: default value
	// become one with the machines
	"use robot voice"	: 0
```

### weaponcond2.nut
- Rewrite of `weaponcond.nut` for Shenanigans originaly made by `jugheadbomb`
```js
//	Attribute Name				: default value
	// Apply conditions on spawn
	// uses the format
	// "condnumber duration|"
	// where ` ` is the seperator, and `|` is to separate conditions
	"add cond from spawn"		: ""

	// Apply conditions on resupply
	"add cond from resupply"	: ""

	// apply conds while weapon is in loadout
	"add cond while wearer"		: 0 // addcond 0 not supported
	// apply conds while weapon is active
	"add cond while active"		: 0 // addcond 0 not supported
	// apply conds while weapon is not active
	"add cond while not active"	: 0 // addcond 0 not supported
```

## Fixes
Many Fixes that i have had to make

### bricklos.nut
- Prevents bricks from blocking los
- - <sub>yes this is an issue in base game</sub>

### fix_projectile_speed.nut
- Prevent Console warnings about projectiles too fast!
- - <sub>they print 1 warning on spawn instead of constantly</sub>

### fix_strings.nut
- Prevent Server crashes by purging entity strings on alot of entities
- - <sub>i wish this didnt happen so often but it does.</sub>

### meter_damage_charge.nut
- Allow more meter weapons to gain charge via damage done
```js
//	Attribute Name				: default value
	// Item Meter starts empty instead of full
	"item_meter_starts_empty" 	: false // (0)
```

### passive_reload_fix.nut
- Fixes `passive reload holstered` not working on non-crossbows
- - Also allows you to manipulate the passive reload time by increasing `passive reload holstered`
