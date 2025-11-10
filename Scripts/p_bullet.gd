extends Node2D

const SPEED = 700;
const THRESHOLD = -445;
@onready var GLOBE_X = global_position.x # treat it like a constant

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x = GLOBE_X
	global_position.y -= SPEED * delta
	
	if global_position.y <= THRESHOLD:
		queue_free()
