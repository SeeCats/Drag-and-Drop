extends Effect
## Stages token writes
class_name TokenPlacer


@export var chance_per_tier : float = 0.25
@export var glyph : Glyph = preload("res://combat/effects/modifier/none/none.tres")
@export var row : TokenWrite.Row = TokenWrite.Row.DICE
enum IndexType {RANDOM, EMPTY_RANDOM, OCCUPIED_RANDOM, BASE, MULT, ANTI}
@export var index_type : IndexType = IndexType.RANDOM


## Requests a token in the correct place.
func effect(event: GameEvent)->bool:
	if event is CommitEvent and (event as CommitEvent).followup:
		return false   # owner 12-23: placements stage on the placement pass only
	var rng : RandomNumberGenerator = RunState.keyed_rng([id])   # owner 12-21: the preview and the commit agree on the proc and the spot
	if tier * chance_per_tier < rng.randf(): #roll if it procs
		return false
	var write := TokenWrite.new()
	write.glyph = glyph
	write.row = row
	if not match_index_write(write, event.find_empty_list(row), rng):
		return false          # no valid target — nothing staged
	event.token_write_list.append(write)
	return true


## Fills {chance} with the tier's proc chance.
func describe(described_tier: int) -> String:
	return description.format({"chance": int(described_tier * chance_per_tier * 100)})


## writes the write.index depending on the index_type
func match_index_write(write:TokenWrite, open_list: Array[int], rng: RandomNumberGenerator):
	var acted = false
	match index_type:
		IndexType.RANDOM:
			write.index = rng.randi_range(0,2)
			acted = true
			
		IndexType.EMPTY_RANDOM:
			if open_list.is_empty():
				acted = false
			else:
				write.index = RunState.pick_from(open_list, rng)
				acted = true
				
		IndexType.OCCUPIED_RANDOM:
			var filled_list : Array[int] = [0, 1, 2]
			for i in open_list:
				filled_list.erase(i)
			if filled_list.is_empty():
				acted = false
			else:
				write.index = RunState.pick_from(filled_list, rng)
				acted = true
				
		IndexType.BASE:
			write.index = 0
			acted = true
		
		IndexType.MULT:
			write.index = 1
			acted = true
		
		IndexType.ANTI:
			write.index = 2
			acted = true
	
	return acted
