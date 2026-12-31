extends Resource
class_name Gear

# A gear piece is one prefix and one suffix (GDD §5); there is no slot type (owner 12-31), up to 4 are worn (PlayerResource.MAX_GEAR).
# Owner 12-31: a piece points into the mod catalog instead of storing its mods, so a catalog change reaches pieces already owned.
# The save holds the pointers (ids) and what the piece rolled for itself (ease, tier); resolve() rebuilds the mods at load.
# A pointer that finds nothing becomes the passive none (NoneEffect), with the reason.
# Worn pieces are granted as mods at run start (RunState.start_run).

@export var gear_name : String = "Gear00"
## the generator's id: gen_<family>_<cue>_<key_by>_<key_value>_<key_value_b>_<target>, each part a catalog chunk
@export var prefix_id : String = ""
@export var prefix_eased : bool = false
@export var prefix_tier : int = 1
## the suffix's id (a SUFFIXES row)
@export var suffix_id : String = ""
@export var suffix_tier : int = 1

## the mods, rebuilt from the catalog by resolve(); never saved
var prefix : Effect
var suffix : Effect


## Rebuilds the piece's mods from the catalog.
func resolve() -> void:
	prefix = BoonCatalog.generator_from_id(prefix_id, prefix_eased)
	suffix = BoonCatalog.suffix_from_id(suffix_id)


## The colour of the prefix's token, for the gear's star (white without one).
func icon_color() -> Color:
	if prefix is GeneratorEffect and (prefix as GeneratorEffect).glyph:
		return (prefix as GeneratorEffect).glyph.color
	return Color.WHITE
