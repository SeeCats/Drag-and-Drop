extends Effect
class_name StatEffect

# A player stat mod (launch roster): never dispatched; RunState reads the held ones.
# Flat kinds stack per pick and ignore the tier cap (owner 11-29: no tier limit); percent kinds are tiered, highest wins.

enum Kind { MAX_HP_FLAT, MAX_HP_PERCENT, PIERCE, ACCURACY, CONNECTION }

@export var kind : Kind = Kind.PIERCE
## the stat's number per tier (index = tier); flat kinds read index 1 per pick
@export var value_list : Array[int] = [0, 1, 1, 1]


## True for the kinds that stack per pick with no tier limit.
func stacks() -> bool:
	return kind in [Kind.MAX_HP_FLAT, Kind.PIERCE, Kind.ACCURACY]


## This grant's contribution at its tier.
func amount() -> int:
	return value_list[clampi(tier, 0, value_list.size() - 1)]


## Fills {value} with the tier's number.
func describe(described_tier: int) -> String:
	return description.format({"value": value_list[clampi(described_tier, 0, value_list.size() - 1)]})
