extends Button

# A title-screen button (GAME START, GEAR). Its scene background-loads while the menu idles, so the click doesn't pay it.
# Title screen mock 12-23: a slow breathe (opacity 0.75 ↔ 1 over 3.2 s); hover brightens border and text (styles in main_menu.tscn).

## one full breathe cycle, seconds
const BREATHE_TIME : float = 3.2

## the scene this button opens (GAME START: the voyage; GEAR: the gear screen, owner 12-31)
@export_file("*.tscn") var scene_path : String = "res://voyage/voyage.tscn"


## Starts warming the voyage scene behind the menu.
func _ready() -> void:
	ResourceLoader.load_threaded_request(scene_path)
	var breathe := create_tween().set_loops()
	breathe.tween_property(self, "modulate:a", 0.75, BREATHE_TIME / 2.0).set_trans(Tween.TRANS_SINE)
	breathe.tween_property(self, "modulate:a", 1.0, BREATHE_TIME / 2.0).set_trans(Tween.TRANS_SINE)


## Switches to the (usually already loaded) scene.
func _on_button_up() -> void:
	get_tree().change_scene_to_packed(ResourceLoader.load_threaded_get(scene_path))
