extends Resource
class_name FloorResource

# One floor of the dungeon: its room pool, its boss, and its economy numbers.

@export var floor_name : String = "Floor 1"
## the frontier draws from these
@export var room_pool : Array[RoomResource] = []
## boss candidates; the run rolls ONE at start (the mark), forced into the frontier at threshold
@export var boss_pool : Array[RoomResource] = []
## mods offered as fight-clear boons (pick 1 of 3 or skip)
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
