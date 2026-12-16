extends Resource
class_name FloorResource

# One floor of the dungeon: its room pool, its boss, and its economy numbers.

@export var floor_name : String = "Floor 1"
## fight rooms drawn until hard_after rooms have passed
@export var easy_pool : Array[RoomResource] = []
## fight rooms drawn from then on (replaces easy_pool); upgraded monsters + elites
@export var hard_pool : Array[RoomResource] = []
## non-fight rooms (campfire, ...), drawable all floor long
@export var rest_pool : Array[RoomResource] = []
## rooms advanced (passes count) before the hard pool takes over
@export var hard_after : int = 5
## boss candidates; the run rolls ONE at start (the mark), forced into the frontier at threshold
@export var boss_pool : Array[RoomResource] = []
## unused since 2026-12-10: fight-clear boons come from BoonCatalog (the full launch roster)
@export var boon_pool : Array[Effect] = []
## the mod trees this floor deals in; drawn cards advertise one at random
@export var family_glyph_list : Array[Glyph] = []
## pool >= this = the boss is found
@export var threshold : int = 30
## run-start info (the contract's seed; sized well below the threshold)
@export var dossier : int = 10
## leak = base + random(0..spread) — FLAT, never grows (tax the bar, not the wallet; the pursuit floor is the governor)
@export var leak_base : int = 1
@export var leak_spread : int = 2
## added to every monster's base armor / evasion on this floor (+1 / +2 / +3 on floors 2-4)
@export var monster_armor_bonus : int = 0
@export var monster_evasion_bonus : int = 0
