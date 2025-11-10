extends Node2D

var dir = -1
var global_y = 0
var speed = 400.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.y = global_y
	global_position.x += speed * dir * delta
	
	speed = lerp(speed, 350.0, 0.5 * delta)
	
	if global_position.x > 380 or global_position.x < -380:
		queue_free()
