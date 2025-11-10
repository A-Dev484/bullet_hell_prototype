extends Node2D

const BALL = preload("uid://b41anam7eh3s3")
var ball
@onready var balls: Node2D = $Balls # haha balls
@onready var timer: Timer = $Timer # no i didnt feel like fucking naming this
@onready var globe_x = global_position.x

func _ready() -> void:
	create_balls()
	timer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x = globe_x
	
	if balls.get_child_count() == 0:
		queue_free()


func create_balls():  # create new balls
	ball = BALL.instantiate()
	balls.add_child(ball)
	ball.dir = Vector2.from_angle(deg_to_rad(75))
	ball = BALL.instantiate() 
	balls.add_child(ball)
	ball.dir = Vector2.from_angle(deg_to_rad(105))
	ball = BALL.instantiate() # 50% more balls :money_mouth:
	balls.add_child(ball)
