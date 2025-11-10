extends CharacterBody2D

const AiFuncs = preload("res://Scripts/ai_funcs.gd")
var ai = AiFuncs.new()
var tracking_finished = false

#Variables
const SPEED = 300.0
var resting = false

#nodes
@onready var player: CharacterBody2D = $"../player"
@onready var rest: Timer = $Rest
@onready var complement: Node = $Complement
@onready var uncomplement: Node2D = $Uncomplement

# ATTACKS ----------------------------------------------------------------------------------------------------

# Phase 1
const BALLER = preload("uid://b4vpbb77n22mu")
var ball_instance = null

const RAND_RAIN = preload("uid://d05lp02spwd02")
var rand_rain_instance = null

const CENTER = preload("uid://chlyeqhlx7hai")
var center_instance = null

const SIDE_LASER = preload("uid://breaybclsr7lb")
var side_laser_instance = null

# Phase 2
const laser = preload("res://Scenes/light_amplification_by_stimulated_emission_of_radiation.tscn")
var laser_instance = null
@onready var laser_lifetime: Timer = $"Attack Timers/Laser Lifetime"
var laser_states = 0; # wooo magic numbers (im too lazy to make enums again)
# 0 = cold, 1 = firing, 2 = just finshed firing

const RAIN = preload("uid://doroiei0nosyv")
var rain_instance = null

const STORM = preload("uid://bmxbbm3ewdtky")
var storm_instance = null


# PHASES AND STATES ----------------------------------------------------------------------------------------
# this is gonna be my sad excuse for a state machine
enum states_1 {REST, RAND_RAIN, SIDE_LASER, CENTER, BALL};
enum states_2 {REST, LASER, BALL, RAIN, STORM};
var state = states_1.REST; 
var phase = 1;	# For debugging you can set this number to whatever phase you need to start at
# To make him not do anything just set it to 0

func _process(delta: float) -> void:
	# I will try my very fucking best to keep this readable
	match phase:
		
		1: # PHASE 1 -------------------------------------------
			match state:
				
				states_1.REST:
					if !resting:
						resting = true
						rest.start()
				
				states_1.RAND_RAIN:
					@warning_ignore("narrowing_conversion")
					if abs(ai.center(position.x)) > 5:
						@warning_ignore("narrowing_conversion")
						position.x += ai.center(position.x) * delta
					else:
						if complement.get_child_count() == 0:
							rand_rain_instance = RAND_RAIN.instantiate()
							complement.add_child(rand_rain_instance)
							state = states_1.REST
				
				states_1.BALL:
					@warning_ignore("narrowing_conversion")
					if abs(ai.track_player(position.x, player.position.x)) > 5 and !tracking_finished:
						@warning_ignore("narrowing_conversion")
						position.x += ai.track_player(position.x, player.position.x) * delta
					else:
						tracking_finished = true
						ball_instance = BALLER.instantiate()
						add_child(ball_instance)
						ball_instance.position.y += 276
						
						state = states_1.REST
				
				states_1.SIDE_LASER:
					@warning_ignore("narrowing_conversion")
					if abs(ai.center(position.x)) > 5:
						@warning_ignore("narrowing_conversion")
						position.x += ai.center(position.x) * delta
					else:
						if complement.get_child_count() == 0:
							side_laser_instance = SIDE_LASER.instantiate()
							complement.add_child(side_laser_instance)
							state = states_1.REST
				
				states_1.CENTER:
					@warning_ignore("narrowing_conversion")
					if abs(ai.center(position.x)) > 5:
						@warning_ignore("narrowing_conversion")
						position.x += ai.center(position.x) * delta
					else:
						if uncomplement.get_child_count() == 0:
							center_instance = CENTER.instantiate()
							uncomplement.add_child(center_instance)
							state = states_1.REST
				
				# Auto corrects to the current phase only if in the resting state
				_:
					if (resting):
						state = states_1.REST
		
		2: # PHASE 2 -------------------------------------------
			match state:
				
				states_2.REST:
					if !resting:
						resting = true
						rest.start()
				
				states_2.LASER:
					# Tracking code 
					@warning_ignore("narrowing_conversion")
					if abs(ai.track_player(position.x, player.position.x)) > 5 and !tracking_finished:
						@warning_ignore("narrowing_conversion")
						position.x += ai.track_player(position.x, player.position.x) * delta
					else:
						tracking_finished = true
						if laser_states == 0: # dont remove this conditional dumbass, it makes the laser only fire once
							laser_instance = laser.instantiate()
							add_child(laser_instance)
							laser_instance.position.y += 75
							laser_lifetime.start()
							laser_states = 1 # firing
							
						if laser_states == 2:
							laser_states = 0
							state = states_2.REST
				
				states_2.BALL:
					@warning_ignore("narrowing_conversion")
					if abs(ai.track_player(position.x, player.position.x)) > 5 and !tracking_finished:
						@warning_ignore("narrowing_conversion")
						position.x += ai.track_player(position.x, player.position.x) * delta
					else:
						tracking_finished = true
						ball_instance = BALLER.instantiate()
						add_child(ball_instance)
						ball_instance.position.y += 276
						
						state = states_2.REST
				
				states_2.RAIN:
					@warning_ignore("narrowing_conversion")
					if abs(ai.center(position.x)) > 5:
						@warning_ignore("narrowing_conversion")
						position.x += ai.center(position.x) * delta
					else:
						if complement.get_child_count() == 0:
							rain_instance = RAIN.instantiate()
							complement.add_child(rain_instance)
							rain_instance.global_position.y = -500
							state = states_2.REST
				
				states_2.STORM:
					@warning_ignore("narrowing_conversion")
					if abs(ai.center(position.x)) > 5:
						@warning_ignore("narrowing_conversion")
						position.x += ai.center(position.x) * delta
					else:
						if complement.get_child_count() == 0:
							storm_instance = STORM.instantiate()
							complement.add_child(storm_instance)
							state = states_2.REST
#                        ^ SEVEN INDENTS!!!!!

				# Auto corrects to the current phase only if in the resting state
				_:
					if (resting):
						state = states_2.REST
		
		3: # PHASE 3 -------------------------------------------
			pass
		
		
		4: # PHASE 4 -------------------------------------------
			pass
		
		

# ATTACK PICKERS -------------------------------------------

func _pick_attack_1() -> states_1:
	tracking_finished = false
	if uncomplement.get_child_count() == 0:
		var attack = randi_range(0, 3)
		match attack:
			0:
				return states_1.BALL
			1:
				if complement.get_child_count() == 0:
					return states_1.RAND_RAIN
			2:
				if complement.get_child_count() == 0:
					return states_1.SIDE_LASER
			3:
				if complement.get_child_count() == 0 and uncomplement.get_child_count() == 0:
					return states_1.CENTER
		return _pick_attack_1() # recursive function rahhhhh
	return states_1.REST

func _pick_attack_2() -> states_2:
	tracking_finished = false
	var attack = randi_range(0, 3)
	#var attack = 1 # for debug purposes
	match attack:
		0:
			return states_2.LASER
		1:
			return states_2.BALL
		2:
			if complement.get_child_count() == 0:
				return states_2.RAIN
		3:
			if complement.get_child_count() == 0:
				return states_2.STORM
	return _pick_attack_2() # recursive function rahhhhh

# ----------------------------------------------------------

func _on_rest_timeout() -> void:
	resting = false
	match phase:
		1:
			state = _pick_attack_1()
		2:
			state = _pick_attack_2()
		3:
			pass

func _on_laser_lifetime_end() -> void:
	laser_states = 2 # just finished firing
