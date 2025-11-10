extends CharacterBody2D

const SPEED = 280.0
const JUMP_VELOCITY = -400.0

var health = 10;
var health_bars = ["null error", "[", "[]", "[][", "[][]", "[][][", "[][][]", "[][][][", "[][][][]", "[][][][][", "[][][][][]"]
var invincible = false
var flash_ship2 = true
var can_shoot = true

@onready var hitbox: Area2D = $Area2D
@onready var ship: Sprite2D = $Ship
@onready var hitbox_sprite: Sprite2D = $Hitbox
@onready var label: Label = $"../Control/Panel/Label"
@onready var i_frames: Timer = $"Area2D/I Frames"
@onready var flash: Timer = $Flash
@onready var shoot_cooldown: Timer = $"Shoot cooldown"
@onready var bullets: Node2D = $Bullets
const SHIP_2 = preload("res://Sprites/ship-2.png")
const SHIP = preload("res://Sprites/ship.png")
const P_BULLET = preload("uid://csj0mgp583qqf")
var bullet_instance = null

func _ready() -> void:
	i_frames.wait_time = 2
	flash.wait_time = 0.1

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	label.text = "HEALTH: " + health_bars[health]
	
	#print(rad_to_deg(Vector2(0,0).angle_to_point(position)))
	
	if hitbox.has_overlapping_areas():
		_on_hit()

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_vector("Left", "Right", "Up", "Down")
	if direction:
		if Input.is_action_pressed("Focus"):
			velocity.x = direction.x * (SPEED / 2)
			velocity.y = direction.y * (SPEED / 2)
		else:
			velocity.x = direction.x * SPEED
			velocity.y = direction.y * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	# Movment constraints doesnt let player go offscreen
	if position.x >= 275 and direction.x > 0 or position.x <= -275 and direction.x < 0:
		velocity.x = 0
	if position.y >= 375 and direction.y > 0 or position.y <= -375 and direction.y < 0:
		velocity.y = 0

	
	if Input.is_action_pressed("Focus"):
		hitbox_sprite.visible = true
	else: 
		hitbox_sprite.visible = false

	if Input.is_action_pressed("Shoot") and can_shoot:
		bullet_instance = P_BULLET.instantiate()
		bullets.add_child(bullet_instance)
		
		shoot_cooldown.start()
		can_shoot = false

	move_and_slide()


func _on_hit() -> void: # Triggers whenever the Area 2d has another area 2d enter it
	if !invincible:
		#print("hit!")
		health -= 1
		if health < 0: # so health doesnt go into negatives
			health = 0
		invincible = true
		flash.start()
		i_frames.start()


func _on_i_frames_end() -> void: # triggers when i frames end
	#print("no more i frames")
	invincible = false
	flash.stop()
	ship.texture = SHIP

# toggles the variable to make ship flash
func _on_flash() -> void: # Flash timeout
	if flash_ship2:
		flash_ship2 = false
		ship.texture = SHIP
	else:
		flash_ship2 = true
		ship.texture = SHIP_2


func _on_shoot_cooldown_timeout() -> void:
	can_shoot = true
