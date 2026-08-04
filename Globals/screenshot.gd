extends Node
# Debug screenshot tool: F12 captures the current viewport to screenshots/<timestamp>.png.
# Editor runs only — res:// is read-only in exported builds, so this is a dev aid for UI verification, not shipped UI.

const DIR := "res://screenshots"

# Exported builds can't write res://, so there the tool removes itself instead of eating F12 and failing the save.
## Editor runs only; makes the screenshots folder.
func _ready() -> void:
	if not OS.has_feature("editor"):
		queue_free()
		return
	DirAccess.make_dir_recursive_absolute(DIR)

## F12 → capture.
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F12:
		_capture()
		get_viewport().set_input_as_handled()

## Saves the viewport as a timestamped png.
func _capture() -> void:
	await RenderingServer.frame_post_draw          # ensure the frame is drawn first
	var img := get_viewport().get_texture().get_image()
	var stamp := Time.get_datetime_string_from_system().replace(":", "-").replace("T", "_")
	var path := "%s/shot_%s.png" % [DIR, stamp]
	var err := img.save_png(path)
	print("screenshot: ", path if err == OK else "FAILED (err %d)" % err)
