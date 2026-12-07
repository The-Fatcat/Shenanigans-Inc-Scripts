# Hai :3

These are all the VScripts i have made for Shenanigans-Inc

i might update these when i update my scripts on there

<3


<sub>blame github for terrible indention!</sub>

## Basic Documentaion!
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
- - W.I.P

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
	"pprojectiles follow crosshair max speed"	: 10000.0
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