## Attribute Defines
```js
	"50000"
	{
		"name"					"ball model"
		"attribute_type"		"string"
	}
	"50001"
	{
		"name"					"ball model scale"
	}
	"50002"
	{
		"name"					"ball skin"
	}
	"50003"
	{
		"name"					"ball color"
		"attribute_type"		"string"
	}
	"50004"
	{
		"name"					"ball launch sound"
		"attribute_type"		"string"
	}
	"50005"
	{
		"name"					"ball hit sound"
		"attribute_type"		"string"
	}
	"50006"
	{
		"name"					"ball speed mult"
		"description_string"	"Baseballs move at %s1% speed"
		"description_format"	"value_is_percentage"
	}
	"50007"
	{
		"name"					"ball gravity mult"
		"description_string"	"Baseballs have %s1% gravity"
		"description_format"	"value_is_percentage"
	}
	"50008"
	{
		"name"					"ball launch angle"
		"attribute_type"		"string"
	}
	"50009"
	{
		"name"					"ball lifetime"
		"description_string"	"Baseballs Live for only %s1 seconds"
		"description_format"	"value_is_additive"
		"effect_type"			"negative"
	}
	"50010"
	{
		"name"					"ball hitbox size mult"
	}
	"50011"
	{
		"name"					"ball max bounces"
		"description_string"	"Baseballs can only bounce %s1 times"
		"description_format"	"value_is_additive"
		"effect_type"			"negative"
	}
	"50012"
	{
		"name"					"ball damage"
		// "description_string"	"Baseballs deal %s1 damage" // optional
		"description_format"	"value_is_additive"
	}
	"50013"
	{
		"name"					"ball heal on hit"
		"description_string"	"Baseballs Heal for %s1 health on hit"
		"description_format"	"value_is_additive"
		"effect_type"			"positive"
	}
	"50014"
	{
		"name"					"ball no stun"
		"description_string"	"Baseballs Dont stun on Hit"
		"description_format"	"value_is_additive"
		"effect_type"			"negative"
	}
	"50015"
	{
		"name"					"ball hit teammate attribute"
		"attribute_type"		"string"
	}
	"50016"
	{
		"name"					"ball hit enemy attribute"
		"attribute_type"		"string"
	}
	"50017"
	{
		"name"					"ball kill icon"
		"attribute_type"		"string"
	}
	"50018"
	{
		"name"					"ball explodes"
		"description_string"    "Baseball explodes when dying"
		"description_format"	"value_is_additive"
	}
	"50019"
	{
		"name"					"ball hit teammate cond"
		"attribute_type"		"string"
	}
	"50020"
	{
		"name"					"ball hit teammate self cond"
		"attribute_type"		"string"
	}
	"50021"
	{
		"name"					"ball hit enemy cond"
		"attribute_type"		"string"
	}
	"50022"
	{
		"name"					"ball hit enemy self cond"
		"attribute_type"		"string"
	}
	"50023"
	{
		"name"					"ball explosion damage"
	}
	"50024"
	{
		"name"					"ball explosion always gib"
	}
	"50025"
	{
		"name"					"ball launch offset"
		"attribute_type"		"string"
		// front left up
	}
	// bump past future ball stuff
	"50030"
	{
		"name"					"mirv health"
		// "description_string"    "Mirv has %s1 health" // optional
		"description_format"	"value_is_additive"
	}
	"50031"
	{
		"name"					"sticky health"
		// "description_string"		"Bombs has %s1 health" // optional
		"description_format"	"value_is_additive"
	}
	// Corrosion stuff (also bump)
	"50040"
	{
		"name"					"corrosion on hit"
		"description_string"	"Applies a corrosion effect on hit"
		"description_format"	"value_is_additive"
		"custom_color"          "223 203 51 255" // optional
	}
	"50041"
	{
		"name"					"corrosion on crit"
		"description_string"	"Applies a corrosion effect on Crit"
		"description_format"	"value_is_additive"
		"custom_color"          "223 203 51 255" // optional
	}
	"50042" // no descriptions needed
	{
		"name"					"corrosion tick duration"
	}
	"50043"
	{
		"name"					"corrosion damage percent"
	}
	"50044"
	{
		"name"					"corrosion damage add"
	}
	"50045"
	{
		"name"					"corrosion drop puddle"
	}
	"50046"
	{
		"name"					"corrosion remove from kits"
	}
	// explode backstabber
	"50050"
	{
		"name"					"explode when backstabbed"
		"description_string"	"When Backstabbed: Explode!"
		"description_format"	"value_is_additive"
		"effect_type"			"positive"
		"custom_color"			"223 203 51 255" // optional
	}
	"50051"
	{
		"name"					"explode when backstabbed no wep"
	}
	// Flame sentry
	"50060"
	{
		"name"					"Flamethrower sentry"
		"description_string"	"Replaces your sentry with a shorter ranged Flamethrower sentry"
		"description_format"	"value_is_additive"
		"custom_color"			"223 203 51 255" // optional
		"effect_type"			"positive"
	}
	// following projectiles
	"50070"
	{
		"name"					"projectiles follow crosshair"
		"description_string"    "Projectiles home into cursor"
		"description_format"	"value_is_additive"
		"custom_color"          "223 203 51 255"	// optional
	}
	"50071"
	{
		"name"					"projectiles always follow crosshair"
		"description_string"    "Projectiles Always home into cursor"
		"description_format"	"value_is_additive"
		"custom_color"          "223 203 51 255"	// optional
	}
	"50072" // the following projectile follow attributes are left blank on purpose
	{
		"name"					"projectiles follow crosshair no sound"
	}
	"50073"
	{
		"name"					"projectiles follow crosshair no dot"
	}
	"50074"
	{
		"name"					"projectiles follow crosshair min angle"
	}
	"50075"
	{
		"name"					"projectiles follow crosshair max angle"
	}
	"50076"
	{
		"name"					"projectiles follow crosshair max turn angle"
	}
	"50077"
	{
		"name"					"projectiles follow crosshair max turn angle speed"
	}
	"50078"
	{
		"name"					"projectiles follow crosshair min speed"
	}
	"50079"
	{
		"name"					"projectiles follow crosshair max speed"
	}
	"50080"
	{
		"name"					"projectiles follow crosshair start time"
	}
	"50081"
	{
		"name"					"allowed crosshair homing projectiles"
		"attribute_type"		"string"

		// Values are from `override projectile type` seperated by `-`
		// "value" "2-12" would be all rockets
		// for base rockets: 2
		// for any arrow related: 8
		// for cow mangler: 12
	}
	"50082"
	{
		"name"					"projectiles follow crosshair unlock sound"
		"attribute_type"		"string"
	}
	"50083"
	{
		"name"					"projectiles follow crosshair lock sound"
		"attribute_type"		"string"
	}
	// lunchbox attributes
	"50090"
	{
		"name"					"mod ignite on eat"
		"description_string"    "On Consume: Ignite self for %s1 seconds"
		"description_format"	"value_is_additive"
		"precision" 		"2"
	}
	"50090"
	{
		"name"					"apply attributes on consume"
		"attribute_type"		"string"
	}
	"50091"
	{
		"name"					"apply conds on consume"
		"attribute_type"		"string"
	}
	// Macro Attributes
	"50100"
	{
		"name"					"add attributes on taunt"
		"attribute_type"		"string"
	}
	"50101"
	{
		"name"					"add conds on taunt"
		"attribute_type"		"string"
	}
	"50102"
	{
		"name"					"remove attributes on taunt"
		"attribute_type"		"string"
	}
	"50103"
	{
		"name"					"remove conds on taunt"
		"attribute_type"		"string"
	}
	"50104"
	{
		"name"					"taunt stuff requires kills"
	}
	"50105"
	{
		"name"					"minicrit while rocket jumping"
		"description_string"	"Mini-crit while rocket jumping"
		"description_format"	"value_is_additive"
		"effect_type"			"positive"
	}
	"50106"
	{
		"name"					"unhook from victim time"
	}
	"50107"
	{
		"name"					"unhook from victim next attack"
	}
	"50108"
	{
		"name"					"dmg from sentry reduced"
		"attribute_class"		"dmg_from_sentry_reduced" // for bullets
		"description_string"	"Damage taken from sentries reduced by %s1%"
		"description_format"	"value_is_percentage"
		"effect_type"			"positive"
	}
	"50109"
	{
		"name"					"full stun on hit"
		"description_string"	"On hit: stun enemy for %s1 seconds"
		"description_format"	"value_is_additive"
		"effect_type"			"positive"
		"precision"				"1"
	}
	"50110"
	{
		"name"					"disguise on kill"
		"description_string"	"On Wearer Kill: Disguise as target"
		"description_format"	"value_is_additive"
		"effect_type"			"positive"
	}
	"50111"
	{
		"name"					"force slot on hit"
	}
	"50112"
	{
		"name"					"no full crit against tranq"
		"description_string"	"Tranquilized hits only mini-crit instead of full crit"
		"description_format"	"value_is_additive"
		"effect_type"			"negative"
	}
	"50113"
	{
		"name"					"shove damage"
	}
	"50114"
	{
		"name"					"apply mark for crits on hit"
		"description_string"	"On Hit: Victim takes full crits for %s1 seconds"
		"description_format"	"value_is_additive"
		"precision"				"1"
		"effect_type"			"positive"
	}
	"50115"
	{
		"name"					"apply mark for crits on backstab"
		"description_string"	"On Backstab: Victim takes full crits for %s1 seconds"
		"description_format"	"value_is_additive"
		"precision"				"1"
		"effect_type"			"positive"
	}
	"50116"
	{
		"name"					"apply mark for crits on headshot"
		"description_string"	"On Headshot: Victim takes full crits for %s1 seconds"
		"description_format"	"value_is_additive"
		"precision"				"1"
		"effect_type"			"positive"
	}
	"50117"
	{
		"name"					"custom shove"
		"attribute_type"		"string"
		// in format "recharge_time hit_delay"
	}
	// 
	"50118"
	{
		"name"					"melee heal allies on hit"
		"description_string"	"On hit ally: Heal them for %s1 HP!"
		"description_format"	"value_is_additive"
		"effect_type"			"positive"
	}
	//
	"50120"
	{
		"name"					"use robot voice"
		// "description_string"    "Your Voice was Replaced by a Machine. . ." // optional
		"custom_color"          "223 203 51 255"
	}
	//
	"50130"
	{
		"name"					"add cond while active"
	}
	"50131"
	{
		"name"					"add cond while wearer"
	}
	"50132"
	{
		"name"					"add cond while not active"
	}
	"50133"
	{
		"name"					"add cond from spawn"
		"attribute_type"		"string"
	}
	"50134"
	{
		"name"					"add cond from resupply"
		"attribute_type"		"string"
	}
	// disruptor
	"50140"
	{
		"name"					"emp sapper"
	}
	"50141"
	{
		"name"					"emp sapper radius"
	}
	"50142"
	{
		"name"					"emp sapper lifetime"
	}
	"50143" // ?
	{
		"name"					"emp sapper throw distance"
	}
```