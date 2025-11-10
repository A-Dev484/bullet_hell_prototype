extends Node2D

# yes thats it lol

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if get_child_count() == 0:
		queue_free()
