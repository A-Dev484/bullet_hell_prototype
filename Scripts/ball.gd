extends CharacterBody2D

var dir = Vector2(0, 1).normalized()
var speed = 350.0

func _process(delta: float) -> void:
	#print(global_position.y)
	global_position.x += dir.x * speed * delta
	global_position.y += dir.y * speed * delta

	speed = lerp(speed, 150.0, 0.4 * delta)

	# "I hope your balls get hit by particle accellerator" - Marisa sprite from touhou 4
	if global_position.y >= 490:
		queue_free()
	elif global_position.x > 380 or global_position.x < -380:
		queue_free()
