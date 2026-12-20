extends Node3D


var rotate_max = 90
var rotate_min = 0

var direction = 1
var rotation_speed = 100

var stretch_max = 4
var stretch_direction = 100
var stretch_speed = 0.02

var power_mult = 3

var state = "rotating"

signal shoot(angle, power)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Mesh.material_override.albedo_color = Color("#dd0003")
	scale.x = 1
	state = "rotating"
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if state == "rotating":
		if rotation_degrees.z > rotate_max:
			direction = -1
		elif rotation_degrees.z < rotate_min:
			direction = 1	
		rotation_degrees.z += rotation_speed * direction * delta
	
	if state == "stretching":
		if scale.x > stretch_max or scale.x < 1:
			stretch_direction*=-1
		scale.x += stretch_speed * stretch_direction * delta
		
	if state == "frozen":
		pass
	pass

	
func _input(event):
	#if (event is InputEventKey and (event.pressed and event.keycode == KEY_SPACE)) or (event is InputEventScreenTouch) or (event is InputEventMouseButton):
	if event is InputEventMouseButton and event.is_pressed() == false:
			if state == "frozen":
				pass
			if state == "rotating":
				state = "stretching"
			elif state == "stretching":
				shoot.emit(rotation.z, scale.x * power_mult)
				scale.x = 1
				state = "rotating"

func _on_timer_timeout() -> void:
	state = "frozen"
	$Mesh.material_override.albedo_color = Color("#dedede")
	#dd0003
	pass # Replace with function body.
