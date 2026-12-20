extends Node


var cones: Array = []

@onready var cone_blueprint: Resource = preload("res://cone.tscn")
@onready var start_button: Node3D = $StartButton

var state = "playing"
var score = 0
@onready var arrow: Node3D = $Arrow

func _ready():
	var cone_instance: Node = cone_blueprint.instantiate();
	cones.append(cone_instance);
	add_child(cone_instance)
	cone_instance.position.x = -2.5
	cone_instance.position.y = -1.5
	cone_instance.position.z = 0	

func _unhandled_input(event):
	restart()

func _input(e):
	if e is InputEventMouseButton:
		if e.button_index == MouseButton.MOUSE_BUTTON_LEFT:
			restart()
			
func restart():
	if state == "playing":
		pass
	if state == "end":
		state = "playing"
		var _reload = get_tree().reload_current_scene()
		score = 0
		arrow.state = "rotating"
	pass

func _on_arrow_shoot(angle: Variant, power: Variant) -> void:
	var cone_instance: Node = cone_blueprint.instantiate();
	cones.append(cone_instance);
	add_child(cone_instance)
	cone_instance.position.x = -2.5
	cone_instance.position.y = 1.5
	cone_instance.position.z = 0	
	#cone_instance.apply_impulse(Vector3(cos(angle)*power, sin(angle)*power, 0))
	cone_instance.apply_central_impulse(Vector3(cos(angle)*power, sin(angle)*power, 0))
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	for cone in cones:
		cone.freeze();
	pass # Replace with function body.


func _on_progress_timer_timeout() -> void:
	for cone in cones:
		if cone.position.y > 0:
			cone.remove_grayscale();
			score = score + 1
			$Score.text = str(score)
			await get_tree().create_timer(1).timeout
			print(cone.position.y)
	state = "end"
	start_button.visible = true
	pass # Replace with function body.
