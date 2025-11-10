extends Node2D

const RAIN_LAYER = preload("uid://bpb4is2vmixns")
@onready var layer_object = RAIN_LAYER.instantiate()
@onready var stepper: Timer = $Stepper
var step_counter = 0
var life_counter = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	stepper.start()

func _on_step() -> void:
	step_counter = step(step_counter)
	
func step(count1: int) -> int:
	if life_counter <= 4:
		layer_object = RAIN_LAYER.instantiate()
		add_child(layer_object)	
		layer_object.global_x = 13 * count1
		count1 += 2
		if count1 > 4:
			count1 = 0
		
			life_counter += 1
	elif get_child_count() == 1:
		queue_free()
	return count1
