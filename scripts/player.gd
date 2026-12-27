extends CharacterBody3D

@export var move_speed: float = 4.0
@export var mouse_sensitivity: float = 0.002
@export var touch_look_sensitivity: float = 0.003
@export var gravity_strength: float = 18.0
@export var joystick_radius: float = 90.0

@onready var camera: Camera3D = $Camera3D

var move_touch_index: int = -1
var look_touch_index: int = -1
var interact_touch_index: int = -1
var joystick_origin: Vector2 = Vector2.ZERO
var joystick_input: Vector2 = Vector2.ZERO

func _ready() -> void:
	if not OS.has_feature("mobile"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	var layer := CanvasLayer.new()
	layer.name = "TouchHUD"
	add_child(layer)
	var hud := Control.new()
	hud.set_script(load("res://scripts/touch_hud.gd"))
	layer.add_child(hud)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		_handle_screen_touch(event)
	elif event is InputEventScreenDrag:
		_handle_screen_drag(event)
	elif event is InputEventMouseButton and event.pressed and not OS.has_feature("mobile"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_apply_look(event.relative, mouse_sensitivity)

func _handle_screen_touch(event: InputEventScreenTouch) -> void:
	var view_size: Vector2 = get_viewport().get_visible_rect().size
	if event.pressed:
		if event.position.x < view_size.x * 0.42 and move_touch_index == -1:
			move_touch_index = event.index
			joystick_origin = event.position
			joystick_input = Vector2.ZERO
		elif event.position.x > view_size.x * 0.80 and event.position.y > view_size.y * 0.72 and interact_touch_index == -1:
			interact_touch_index = event.index
			Input.action_press("interact")
		elif look_touch_index == -1:
			look_touch_index = event.index
	else:
		if event.index == move_touch_index:
			move_touch_index = -1
			joystick_input = Vector2.ZERO
		elif event.index == look_touch_index:
			look_touch_index = -1
		elif event.index == interact_touch_index:
			interact_touch_index = -1
			Input.action_release("interact")

func _handle_screen_drag(event: InputEventScreenDrag) -> void:
	if event.index == move_touch_index:
		var offset := event.position - joystick_origin
		joystick_input = (offset / joystick_radius).limit_length(1.0)
	elif event.index == look_touch_index:
		_apply_look(event.relative, touch_look_sensitivity)

func _apply_look(relative: Vector2, sensitivity: float) -> void:
	rotate_y(-relative.x * sensitivity)
	camera.rotate_x(-relative.y * sensitivity)
	camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-80.0), deg_to_rad(80.0))

func _physics_process(delta: float) -> void:
	var input_vector := Vector2.ZERO
	if move_touch_index != -1:
		input_vector = joystick_input
	else:
		input_vector.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
		input_vector.y = Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")
	input_vector = input_vector.limit_length(1.0)

	var direction := (transform.basis * Vector3(input_vector.x, 0.0, input_vector.y)).normalized()
	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed

	if not is_on_floor():
		velocity.y -= gravity_strength * delta
	else:
		velocity.y = 0.0

	move_and_slide()
