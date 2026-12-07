extends Node2D


const SCALE = 2.0


func _physics_process(delta: float) -> void:
	global_position.y = lerpf(global_position.y, 
		Globals.player_pos.y, SCALE * delta)
