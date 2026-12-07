# Hai :3

These are all the VScripts i have made for Shenanigans-Inc

i might update these when i update my scripts on there

<3

## License

This project is licensed under the GPL V3 License - see the [LICENSE](LICENSE) file for details.



<sub>blame github for terrible indention!</sub>

## Custom Attribute Scripts
> [!IMPORTANT]  
> EVERY script requires `fatcat_lib.nut`

None of my scripts were built with 4 team support in mind

They <bold>SHOULD</bold> for the most part still work


### baseball_attribs.nut
- A bunch of attributes for baseball related stuff
```js
//	Attribute Name					: default value
	"ball model"					: ""
	"ball model scale"				: 1
	"ball skin" 					: -1
	"ball color"					: "255 255 255"
	"ball launch sound"				: ""
	"ball hit sound"				: ""

	// physics
	"ball speed mult"				: 1
	"ball gravity mult"				: 1
	"ball launch angle"				: "-5 0 0"
	"ball lifetime"					: -1
	"ball hitbox size mult" 		: 1
	"ball max bounces"				: 0

	"ball damage"					: 0	
	"ball heal on hit"				: 0	
	"ball no stun"					: 0	
	"ball kill icon"				: "" // defaults to "ball"
	"ball hit teammate attribute"   : ""
	"ball hit enemy attribute"  	: ""
	// these attribute ones use the format
	// "attribute name=value=duration|"
	// where `=` is the seperator, and `|` is to separate attributes
	// leaving duration blank will result in infinite duration
	// leaving value blank results in a value of 0
	"ball hit teammate cond"		: ""
	"ball hit teammate self cond"   : ""
	"ball hit enemy cond"			: ""
	"ball hit enemy self cond"  	: ""
	// these attributes use the format
	// "condnumber duration|"
	// where ` ` is the seperator, and `|` is to separate conditions

	// explosion (idk need to work on this)
	"ball explodes"					: 0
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
> [!IMPORTANT]
> W.I.P
> DOES NOT WORK YET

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
//	Attribute Name								: default value
	// home for this weapon
	"projectiles follow crosshair"				: false // (0) 
	// Wearables only! always allow homing
	"projectiles always follow crosshair"		: false // (0)
	// Disable all sounds
	"projectiles follow crosshair no sound"		: false // (0)
	// Disable the visual laser dot
	"projectiles follow crosshair no dot"		: false // (0)
	// Minimum turning angle
	"projectiles follow crosshair min angle"	: 9.0
	// Maximum turning angle
	"projectiles follow crosshair max angle"	: 45.0
	// Minimum following speed
	"projectiles follow crosshair min speed"	: 100.0
	// Maximum following speed
	"projectiles follow crosshair max speed"	: 10000.0
	// Time before newly spawned projectiles can home
	"projectiles follow crosshair start time"	: 0.1

	// Values are from `override projectile type` seperated by `-`
	// "value" "2-12" would be all rockets
	// for base rockets: 2
	// for any arrow related: 8
	// for cow mangler: 12
	"allowed crosshair homing projectiles"		: "2"

	// unlock sound path (auto precaches)
	"projectiles follow crosshair unlock sound"	: ""
	// lock on sound path (auto precaches)
	"projectiles follow crosshair lock sound"	: ""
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
	// Buttons to disable while active (or always on wearables)
	// value is bit flags from
	// https://developer.valvesoftware.com/wiki/Team_Fortress_2/Scripting/Script_Functions/Constants#FButtons
	"disable buttons"					: 0
	// Ignored by sentry guns while active (or always on wearables)
	"ignored by sentrys while active"	: false // (0)
	// Use a Team Color outline while active (or always on wearables)
	"outline while active"				: false // (0)

	// uses the format
	// "attribute name=value=duration|"
	// where `=` is the seperator, and `|` is to separate attributes
	// leaving duration blank will result in infinite duration
	// leaving value blank results in a value of 0
	"add attributes on taunt"			: ""

	// uses the format
	// "condnumber duration|"
	// where ` ` is the seperator, and `|` is to separate conditions
	"add conds on taunt"				: ""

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

	// Disguise as the victims class on kill
	"disguise on kill"					: false // (0)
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
Script fixes

### bricklos.nut
- Prevents bricks from blocking los

### fix_projectile_speed.nut
- Prevent Console warnings about projectiles too fast!

### fix_strings.nut
- Prevent Server crashes by purging entity strings on alot of entities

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