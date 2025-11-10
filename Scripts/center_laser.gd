extends Node2D

var left = 1
var centered = false

func _ready() -> void:
	if global_position.x > 0:
		left = -1

func _process(delta: float) -> void:
	global_position.y = 0
	if !centered:
		global_position.x = lerp(global_position.x, -75.0 * left, delta)
	else:
		global_position.x = lerp(global_position.x, -350.0 * left, delta)

	if abs(global_position.x) - 75 < 5 and !centered:
		centered = true
	elif abs(global_position.x) > 315 and centered:
		print("bleh..")
		queue_free()
