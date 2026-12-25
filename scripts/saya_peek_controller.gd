extends Node3D

@export var visual_scene: PackedScene = preload("res://scenes/saya_peek_visual.tscn")
@export var reveal_duration: float = 0.5
@export var fade_duration: float = 0.55
@export var max_peek_distance: float = 18.0
@export_range(1.0, 30.0, 0.5) var look_angle_degrees: float = 11.0

@onready var player: CharacterBody3D = get_parent() as CharacterBody3D
@onready var camera: Camera3D = player.get_node("Camera3D") as Camera3D

var marker_visuals: Dictionary = {}
var marker_tweens: Dictionary = {}
var active_marker: Marker3D
var chime_player: AudioStreamPlayer3D

func _ready() -> void:
	chime_player = AudioStreamPlayer3D.new()
	chime_player.name = "PayalChime"
	chime_player.set_script(load("res://scripts/saya_payal_chime.gd"))
	add_child(chime_player)
	for marker in get_tree().get_nodes_in_group("saya_peek_marker"):
		if marker is Marker3D:
			var visual := visual_scene.instantiate() as Node3D
			visual.name = "SayaShadow"
			marker.add_child(visual)
			marker_visuals[marker] = visual
			_set_visual_amount(visual, 1.0)

func _process(_delta: float) -> void:
	var candidate := _find_looked_at_marker()
	if candidate == active_marker:
		return
	if active_marker:
		_fade_marker(active_marker, true)
	active_marker = candidate
	if active_marker:
		_fade_marker(active_marker, false)
		chime_player.global_position = active_marker.global_position
		chime_player.call("play_chime")

func _find_looked_at_marker() -> Marker3D:
	var best_marker: Marker3D
	var best_dot := cos(deg_to_rad(look_angle_degrees))
	var origin := camera.global_position
	var forward := -camera.global_transform.basis.z
	var space_state := get_world_3d().direct_space_state
	for marker_variant in marker_visuals.keys():
		var marker := marker_variant as Marker3D
		if not is_instance_valid(marker):
			continue
		var target := marker.global_position + Vector3.UP * 1.0
		var offset := target - origin
		var distance := offset.length()
		if distance > max_peek_distance or distance < 0.1:
			continue
		var alignment := forward.dot(offset / distance)
		if alignment < best_dot:
			continue
		var query := PhysicsRayQueryParameters3D.create(origin, target)
		query.exclude = [player.get_rid()]
		query.collide_with_areas = true
		var hit := space_state.intersect_ray(query)
		if not hit.is_empty():
			continue
		best_dot = alignment
		best_marker = marker
	return best_marker

func _fade_marker(marker: Marker3D, hide_visual: bool) -> void:
	var visual := marker_visuals.get(marker) as Node3D
	if not visual:
		return
	var previous_tween := marker_tweens.get(marker) as Tween
	if previous_tween and previous_tween.is_running():
		previous_tween.kill()
	var current_amount := _get_visual_amount(visual)
	var target_amount := 1.0 if hide_visual else 0.0
	var tween := create_tween()
	marker_tweens[marker] = tween
	tween.tween_method(
		func(value: float) -> void:
			_set_visual_amount(visual, value),
		current_amount,
		target_amount,
		fade_duration if hide_visual else reveal_duration
	)

func _get_visual_amount(visual: Node3D) -> float:
	var mesh := visual.get_node_or_null("Body") as MeshInstance3D
	if mesh and mesh.material_override is ShaderMaterial:
		return float((mesh.material_override as ShaderMaterial).get_shader_parameter("dissolve_amount"))
	return 1.0

func _set_visual_amount(visual: Node3D, amount: float) -> void:
	if visual.has_method("set_dissolve_amount"):
		visual.call("set_dissolve_amount", amount)
