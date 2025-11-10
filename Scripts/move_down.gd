extends Node2D

var global_x
var speed = 360.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x = global_x
	global_position.y += speed * delta
	speed = lerp(speed, 100.0, 0.2 * delta)
	
	if global_position.y >= 490:
		queue_free()
