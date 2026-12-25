extends Control

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	queue_redraw()

func _draw() -> void:
	if not OS.has_feature("mobile"):
		return
	var move_center := Vector2(size.x * 0.17, size.y * 0.79)
	draw_circle(move_center, 66.0, Color(0.55, 0.62, 0.72, 0.12))
	draw_arc(move_center, 66.0, 0.0, TAU, 48, Color(0.78, 0.84, 0.94, 0.48), 2.0)
	draw_circle(move_center, 24.0, Color(0.78, 0.84, 0.94, 0.16))
	var interact_center := Vector2(size.x * 0.88, size.y * 0.82)
	draw_circle(interact_center, 42.0, Color(0.75, 0.58, 0.34, 0.20))
	draw_arc(interact_center, 42.0, 0.0, TAU, 40, Color(0.92, 0.76, 0.52, 0.65), 2.0)
	if ThemeDB.fallback_font:
		draw_string(ThemeDB.fallback_font, interact_center + Vector2(-29.0, 6.0), "USE", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(1.0, 0.91, 0.74, 0.9))
