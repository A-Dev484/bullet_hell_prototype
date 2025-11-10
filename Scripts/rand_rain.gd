extends Node2D

@onready var bullets: Node = $Bullets
@onready var timer: Timer = $Timer
const RAND_RAIN_BULLET = preload("uid://uky2ajctkcv6")
var bullet_instance = null
var cycles = 0

func _ready() -> void:
	timer.start()

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if cycles > 60 and bullets.get_child_count() == 0:
		queue_free()
	

func _on_step() -> void:
	if cycles <= 60:
		bullet_instance = RAND_RAIN_BULLET.instantiate()
		bullets.add_child(bullet_instance)
		bullet_instance.global_position.y = -500
		bullet_instance.global_x = randi_range(-260,260)
		#do it again
		bullet_instance = RAND_RAIN_BULLET.instantiate()
		bullets.add_child(bullet_instance)
		bullet_instance.global_position.y = -500
		bullet_instance.global_x = randi_range(-260,260)
		cycles += 1
