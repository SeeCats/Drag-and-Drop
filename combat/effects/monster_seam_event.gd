extends GameEvent
class_name MonsterSeamEvent

# The monster's real (non-dry) seams: MONSTER_LAND (placements just landed) and MONSTER_COMMIT (the player committed).
# The only moments lasting monster state may change. Effects stage changes here; the controller applies them (effects never write the monster directly).

## this round's live dice, column order (base, mult, anti), for effects to read
var value_list : Array[int] = []
var color_list : Array = []
## staged lasting bonus: Rollables.Element -> +N, added to the monster's color_bonus by the seam
var color_bonus_delta : Dictionary = {}
