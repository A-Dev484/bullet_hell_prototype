extends Area2D

@onready var invincibility: Timer = $Invincibility

var health = 1000;
var invincible = false;

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#print(health)


func _on_hit(area: Area2D) -> void:
	area.get_node("..").queue_free()
	if !invincible:
		health -= 1
		invincible = true
		invincibility.start()


func _on_invincibility_timeout() -> void:
	invincible = false;
