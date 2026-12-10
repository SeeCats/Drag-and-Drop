extends Resource
class_name MonsterResource

# Static, authored monster data. Runtime state (current_hp, current_round, current_pattern)


@export var monster_name : String = "Slime"
@export var texture : Texture2D
@export var max_hp : int = 25
## times this monster must be killed; each spare life refills HP to max
@export var life_count : int = 1
@export var pattern_list : Array[Pattern] = []
## interpreters for this monster's tokens; run on the monster's own EffectHost, never the player's
@export var effect_list : Array[Effect] = []
