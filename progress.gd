extends ColorRect
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	size.x = 40 * ($"../ProgressTimer".time_left / $"../ProgressTimer".wait_time)
	pass


func _on_progress_timer_timeout() -> void:
	pass # Replace with function body.
