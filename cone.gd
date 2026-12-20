extends RigidBody3D

signal fallen;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
func freeze() -> void:
	$Mesh.set_surface_override_material(0, StandardMaterial3D.new())
	pass
	
func remove_grayscale() -> void:
	$Mesh.set_surface_override_material(0, null)
	pass
