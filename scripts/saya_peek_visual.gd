extends Node3D

func set_dissolve_amount(amount: float) -> void:
	var value := clampf(amount, 0.0, 1.0)
	_set_material_amount(self, value)

func _set_material_amount(node: Node, value: float) -> void:
	if node is MeshInstance3D:
		var material := node.material_override as ShaderMaterial
		if material:
			material.set_shader_parameter("dissolve_amount", value)
	for child in node.get_children():
		_set_material_amount(child, value)
