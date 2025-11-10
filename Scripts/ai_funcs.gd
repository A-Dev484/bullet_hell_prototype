extends Node2D

# this is the methods concentration camp

func lerp_to_posX(tolerance: int, maxSpeed: int, x: int, px: int) -> int:
	if x - px >= 60:
		#print("1")
		return -1*maxSpeed
	elif x - px <= -60:
		#print("2")
		return maxSpeed
	elif abs(x - px) <= tolerance:
		return -1*(x - px)
		#print("3")
	else: 
		if x - px < 0:
			#print("4")
			@warning_ignore("integer_division", "narrowing_conversion")
			return maxSpeed * (((x - px))/-100 + 0.5)
		else:
			#print("5")
			@warning_ignore("integer_division", "narrowing_conversion")
			return maxSpeed * (((x - px))/-100 - 0.5)

func track_player(x: int, px: int) -> int:
	return lerp_to_posX(5, 300, x, px)
	
func center(x: int) -> int:
	return lerp_to_posX(5, 300, x, 0);
