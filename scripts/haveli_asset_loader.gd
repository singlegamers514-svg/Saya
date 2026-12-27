extends Node3D
## Optional runtime loader for the downloaded haveli FBX.
## Put the original model at res://assets/environment/house17.fbx.
## The courtyard greybox remains available as a safe fallback.

@export_file("*.fbx", "*.glb", "*.gltf") var model_path: String = "res://assets/environment/house17.fbx"
@export var model_position: Vector3 = Vector3.ZERO
@export var model_rotation_degrees: Vector3 = Vector3.ZERO
@export var model_scale: Vector3 = Vector3.ONE
@export var generate_mesh_collisions: bool = false

var imported_model: Node3D

func _ready() -> void:
	if model_path.is_empty() or not ResourceLoader.exists(model_path):
		push_warning("SAYA haveli asset not found at %s. Keeping courtyard greybox active." % model_path)
		return

	var packed_scene := load(model_path) as PackedScene
	if packed_scene == null:
		push_warning("SAYA could not load haveli asset as a PackedScene: %s" % model_path)
		return

	imported_model = packed_scene.instantiate() as Node3D
	if imported_model == null:
		push_warning("SAYA haveli asset root is not Node3D: %s" % model_path)
		return

	imported_model.name = "Imported_Haveli_Model"
	imported_model.position = model_position
	imported_model.rotation_degrees = model_rotation_degrees
	imported_model.scale = model_scale
	add_child(imported_model)

	if generate_mesh_collisions:
		_add_mesh_collisions(imported_model)

func _add_mesh_collisions(node: Node) -> void:
	for child in node.get_children():
		if child is MeshInstance3D and child.mesh != null:
			(child as MeshInstance3D).create_trimesh_collision()
		else:
			_add_mesh_collisions(child)
