extends Resource
class_name RoomResource

# One frontier card: what the room is, what it holds, what it pays.

enum Type {MONSTER, ELITE, CAMPFIRE, BROKER, TRADER, BOSS}

@export var type : Type = Type.MONSTER
@export var room_name : String = ""
## the fight, for MONSTER / ELITE / BOSS rooms
@export var monster : MonsterResource
## card portrait for no-monster rooms (fight rooms use the monster's texture)
@export var texture : Texture2D
## info paid into the pool on clear
@export var info_payout : int = 10
## the boon family this room advertises (right square on its card)
@export var boon_glyph : Glyph


## The info this room pays on clear; elites pay double their authored payout.
func payout() -> int:
	return info_payout * 2 if type == Type.ELITE else info_payout
