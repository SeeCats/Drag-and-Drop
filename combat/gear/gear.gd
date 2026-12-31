extends Resource
class_name Gear

# A gear piece is one prefix and one suffix (GDD §5); there is no slot type (owner 12-31), up to 4 are worn (PlayerResource.MAX_GEAR).
# Worn pieces are granted as mods at run start (RunState.start_run).

@export var gear_name : String = "Gear00"
## the prefix effect of this gear
@export var prefix : Effect
## the suffix effect of this gear
@export var suffix : Effect


## The colour of the prefix's token, for the gear's star (white without one).
func icon_color() -> Color:
	if prefix is GeneratorEffect and (prefix as GeneratorEffect).glyph:
		return (prefix as GeneratorEffect).glyph.color
	return Color.WHITE
