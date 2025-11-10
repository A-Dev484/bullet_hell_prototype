extends Node2D

var perpendic = false

@onready var side: CharacterBody2D =  $"../../../.."
@onready var player: CharacterBody2D = side.player
@onready var lifetime: Timer = $Lifetime
@onready var laser: Node2D = $Laser
@onready var laser_sprite: Sprite2D = $Laser/laser
const SPIN_LASER_AREA = preload("uid://c78uvufhwridl")
var area = null

var laser_state = 0

func _ready() -> void:
	
	lifetime.start()

	
func _process(delta: float) -> void:
	if perpendic:
		laser.rotation = 0
	if laser_state == 0:
		global_rotation_degrees = rad_to_deg(Vector2(0,0).angle_to_point(player.global_position))

func _on_lifetime_timeout() -> void:
	match laser_state:
		0:
			lifetime.wait_time = 0.2
			lifetime.start()
			laser_state = 1
		1:
			lifetime.wait_time = 2.0
			lifetime.start()
			laser_state = 2
			laser_sprite.visible = true
			area = SPIN_LASER_AREA.instantiate()
			laser.add_child(area)
		2:
			queue_free()
