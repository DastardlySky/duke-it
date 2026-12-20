extends WorldEnvironment

@onready var bg: TextureRect = $CanvasLayer/BG

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bg.material.set_shader_parameter("color_cross",Color("#448ca2"));
	bg.material.set_shader_parameter("color_field",Color("#4e98b0"));
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	bg.material.set_shader_parameter("color_cross",Color("#a1a1a1"));
	bg.material.set_shader_parameter("color_field",Color("#b0b0b0"));
	pass # Replace with function body.
