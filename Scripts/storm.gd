extends Node2D

var counter = 0
const STORM_BULLET = preload("uid://dyta8qkcyy13r")
var bullet
@onready var stepper: Timer = $Stepper
@onready var bullets: Node = $Bullets

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	stepper.start()

func _process(delta: float) -> void:
	if bullets.get_child_count() == 0 && counter >= 100:
		queue_free()

# -200 380
func _on_step() -> void:
	for i in range(3):
		if counter < 100:
			step()
	
func step() -> void:
	bullet = STORM_BULLET.instantiate()
	bullets.add_child(bullet)
	
	if (randi_range(0,1) == 1):
		bullet.global_position.x = randi_range(330, 370)
	else:
		bullet.global_position.x = randi_range(-330, -370)
		bullet.dir = 1
		bullet.rotation = deg_to_rad(180)
	bullet.global_y = randi_range(-200, 380)
	
	counter += 1
