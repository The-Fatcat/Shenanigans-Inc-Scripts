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
		"description_format"	"value_is_additive"
		"description_string"    "Projectiles home into cursor"
		"custom_color"          "223 203 51 255"	// optional
	}
	"50071"
	{
		"name"					"projectiles always follow crosshair"
		"description_format"	"value_is_additive"
		"description_string"    "Projectiles Always home into cursor"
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
		"name"					"projectiles follow crosshair min speed"
	}
	"50077"
	{
		"name"					"projectiles follow crosshair max speed"
	}
	"50078"
	{
		"name"					"projectiles follow crosshair start time"
	}
	"50079"
	{
		"name"					"allowed crosshair homing projectiles"
		"attribute_type"		"string"

		// Values are from `override projectile type` seperated by `-`
		// "value" "2-12" would be all rockets
		// for base rockets: 2
		// for any arrow related: 8
		// for cow mangler: 12
	}
	"50080"
	{
		"name"					"projectiles follow crosshair unlock sound"
		"attribute_type"		"string"
	}
	"50081"
	{
		"name"					"projectiles follow crosshair lock sound"
		"attribute_type"		"string"
	}
```