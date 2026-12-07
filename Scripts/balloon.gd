extends CharacterBody2D

@export var fly_speed: float = 200.0

func _physics_process(_delta: float) -> void:
	var air_ratio: float = float(Globals.balloon_air) / Globals.MAX_BALOON_AIR
	velocity.y = -fly_speed * air_ratio
	Globals.player_pos = global_position
	
	#print(air_ratio)
	
	move_and_slide()
