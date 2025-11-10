extends Node2D

#@onready var badguy = 
@onready var player = $"../.."
@onready var lasers: Node2D = $Lasers
@onready var cooldown: Timer = $Cooldown
const SPIN_LASER = preload("uid://bs5chiyg4e3p2")
var laser_instance = null
var counter = 0;

func _ready() -> void:
	_on_cooldown_timeout()
	cooldown.start()


func _process(delta: float) -> void:
	if (counter > 8 and lasers.get_child_count() == 0):
		queue_free()


func _on_cooldown_timeout() -> void:
	laser_instance = SPIN_LASER.instantiate()
	lasers.add_child(laser_instance)
	if (counter > 3):
		laser_instance = SPIN_LASER.instantiate()
		lasers.add_child(laser_instance)
		laser_instance.perpendic = true
	counter += 1
