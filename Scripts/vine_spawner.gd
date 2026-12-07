extends Node2D


const VINE = preload("uid://mmx7wuw2170y")

const TRIGGER  = 200.0
const VELOCITY = 300.0


func _physics_process(_delta: float) -> void:
	if abs(global_position.y - Globals.player_pos.y) < TRIGGER:
		var vine = VINE.instantiate()
		vine.global_position = global_position
		vine.direction = -1.0 * sign(global_position.x)
		%ParentSpawner.add_child(vine)
		queue_free()
