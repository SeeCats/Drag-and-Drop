extends RichTextLabel
class_name DamageNumber

var vertical_speed :int = 80
var duration : float = 0.4

## Player pop: bounce up, settle, fade, free.
func pop_show():
	self.show()
	_punch()
	var start_y = position.y
	var t = create_tween()
	t.set_parallel(false)   # sequential for the up-then-down chain
	t.tween_property(self, "position:y", start_y - vertical_speed, duration)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	t.tween_property(self, "position:y", start_y, duration)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

	# Fade out in parallel — runs alongside the bounce
	var fade = create_tween()
	fade.tween_property(self, "modulate:a", 0.0, duration * 2)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

	await t.finished
	queue_free()

## Monster pop: same as pop_show but bounces downward.
func pop_show_monster():
	self.show()
	_punch()
	var start_y = position.y
	var t = create_tween()
	t.set_parallel(false)   # sequential for the up-then-down chain
	t.tween_property(self, "position:y", start_y + vertical_speed, duration)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	t.tween_property(self, "position:y", start_y, duration)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

	# Fade out in parallel — runs alongside the bounce
	var fade = create_tween()
	fade.tween_property(self, "modulate:a", 0.0, duration * 2)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

	await t.finished
	queue_free()

## Scale-up-then-settle on spawn.
func _punch() -> void:
	pivot_offset = size / 2
	scale = Vector2(1.6, 1.6)
	create_tween().tween_property(self, "scale", Vector2.ONE, 0.15)\
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

## Plain damage number.
func pop_show_number(number: int):
	text = "[center]%s[/center]" % str(number)
	pop_show()

## Plain damage number, monster variant.
func pop_show_number_monster(number: int):
	text = "[center]%s[/center]" % str(number)
	pop_show_monster()

## MISS pop (a hit lost to anti).
func pop_show_miss():
	text = "[center]MISS[/center]"
	pop_show()
	
## MISS pop, monster variant.
func pop_show_miss_monster():
	text = "[center]MISS[/center]"
	pop_show_monster()

## Blocked pop: shows the original per-hit and the amount reduced.
func pop_show_block(original: int, blocked: int):
	text = "[center]Blocked[/center]\n[center]%d -%d[/center]" % [original, blocked]
	pop_show()

## Blocked pop, monster variant.
func pop_show_block_monster(original: int, blocked: int):
	text = "[center]Blocked[/center]\n[center]%d - %d[/center]" % [original, blocked]
	pop_show_monster()
