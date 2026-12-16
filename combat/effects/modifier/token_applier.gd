## Sets family's tier-scaled field (pips / dice size / duration) on token writes
extends Effect
class_name TokenApplier

## the glyph type this effect applies
@export var glyph : Glyph
@export var  size_list : Array[int] = [4, 6, 8, 10, 12]
@export var duration_list : Array[int] = [1, 2, 3, 4, 5]
@export var pip_list : Array[int] = [1, 2, 3, 4, 5]

enum TierType {PIPS, DICE_SIZE, DURATION, NONE}
@export var tier_type : TierType = TierType.DICE_SIZE

##the effect.write applies based on the tier
func effect(event: GameEvent) -> bool:
	var acted := false
	for write in event.token_write_list:
		if write.glyph != glyph:continue
		match_tier_write(write)
		acted = true
	return acted


## Fills {value} with the tier's table entry.
func describe(described_tier: int) -> String:
	var list : Array[int]
	match tier_type:
		TierType.PIPS:
			list = pip_list
		TierType.DICE_SIZE:
			list = size_list
		TierType.DURATION:
			list = duration_list
		_:
			return description
	return description.format({"value": list[clampi(described_tier, 0, list.size() - 1)]})


## writes the corresponding variable according to the tier type(pips, dice_size, duration)
func match_tier_write(write: TokenWrite) -> void:
	var index : int
	match tier_type:
		TierType.PIPS:
			index = clampi(tier, 0, pip_list.size() - 1)
			write.pips += pip_list[index]   # suffix pips add to the family's base
		TierType.DICE_SIZE:
			index = clampi(tier, 0, size_list.size() - 1)
			write.die_size_bonus += size_list[index]   # "+N to max pips" grows the token's die
		TierType.DURATION:
			index = clampi(tier, 0, duration_list.size() - 1)
			write.duration = duration_list[index]
		TierType.NONE:
			return
