extends Node2D

@onready var life: Timer = $Life
@onready var laser: Sprite2D = $Laser
@onready var charge: Sprite2D = $Charge
@onready var hitbox: Area2D = $Hitbox

var charged = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if charge.scale.x < 0.0948:
		charge.scale.x = lerp(charge.scale.x, 0.095, 5 * delta)
		charge.scale.y = lerp(charge.scale.y, 0.095, 5 * delta)
	elif !charged:
		charged = true
		life.start()
		laser.visible = true
		charge.visible = false
		hitbox.monitorable = true
	else:
		hitbox.position.y = lerp(hitbox.position.y, 0.0, 100 * delta)


func _on_life_insurance_payout() -> void:
	queue_free() # basically, it kills itself
