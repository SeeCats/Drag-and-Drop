extends Character
class_name Monster

## a spare life was spent (HP refilled); the controller wipes the monster's tokens on it
signal revived

@export var monster_name : String = "Slime"
@export var data : MonsterResource   # static authored data; the spawner sets it before add_child
var current_round : int:
	set(new_value):
		current_round = new_value
		current_pattern = pattern_list[current_round % pattern_list.size()]
@export var pattern_list : Array[Pattern]
var current_pattern : Pattern
## the pattern this round is fighting with (current_pattern already points at next round once round_start runs)
var round_pattern : Pattern
## kills still needed; above 1, a death refills HP instead of ending the fight
var lives_left : int = 1
## this round's dice as they landed (base, mult, anti); the pattern resource is never written
var live_value_list : Array[int] = [0, 0, 0]
var live_color_list : Array = [0, 0, 0]
## lasting per-colour bonus for the rest of the fight (kept through revives); only MONSTER_LAND seams add to it
var color_bonus : Dictionary = {}
## runs this monster's token interpreters (MonsterResource.effect_list)
var fx := EffectHost.new()


## Registers with Combatants, loads the resource data, and lands round 1's pattern.
func _ready() -> void:
	super()
	Combatants.monster = self
	_load_data()
	hp.label.set("monster_name", _display_name())   # name shows on this monster's HP bar only
	current_pattern = pattern_list[current_round]
	update_pattern()


## Clears the registry ref on free, guarded so a respawn's new monster isn't clobbered.
func _exit_tree() -> void:
	super()
	if Combatants.monster == self:
		Combatants.monster = null


# null keeps the @export defaults (e.g. a Monster.tscn instanced raw in the editor).
## Pulls static fields from the assigned MonsterResource.
func _load_data() -> void:
	if not data:
		return
	monster_name = data.monster_name
	pattern_list = data.pattern_list
	lives_left = data.life_count
	for effect in data.effect_list:
		fx.add(effect)
	if hp:
		hp.max_hp = data.max_hp
		hp.current_hp = data.max_hp


## The HP-bar name: appends the remaining-lives counter for multi-life monsters.
func _display_name() -> String:
	return monster_name if lives_left <= 1 else "%s ×%d" % [monster_name, lives_left]


## Spends a spare life: refills HP to max, restarts the pattern cycle, returns true when one was spent.
func try_revive() -> bool:
	if lives_left <= 1:
		return false
	lives_left -= 1
	hp.current_hp = hp.max_hp
	current_round = 0   # the next life fights from pattern one again
	hp.label.set("monster_name", _display_name())
	RunLog.record_revive()
	revived.emit()
	return true


## Lands this round's pattern, then advances the pattern cycle.
func round_start():
	super()
	update_pattern()          # round uses the current pattern...
	current_round += 1     # ...then advance for next round


# The controller publishes the projected numbers to CurrentRoll; the monster only lands its dice.
## Lands this round's pattern into the live dice, sets the lookahead, then pings the UI.
func update_pattern():
	round_pattern = current_pattern
	live_value_list.assign([current_pattern.base, current_pattern.mult, current_pattern.anti])
	live_color_list = Pattern.SLOT_COLOR_LIST.duplicate()
	CurrentRoll.next_pattern = pattern_list[(current_round + 1) % pattern_list.size()]
	GlobalSignal.updated_roll.emit()
