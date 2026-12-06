extends Node2D


const VINE = preload("uid://mmx7wuw2170y")

const TRIGGER  = 200.0
const VELOCITY = 300.0

var player_pos = Vector2.ZERO


func _process(_delta: float) -> void:
	if abs(global_position.y - player_pos.y) < TRIGGER:
		var vine = VINE.instantiate()
		vine.global_position = global_position
		vine.direction = -1.0 * sign(global_position.x)
		%ParentSpawner.add_child(vine)
		queue_free()
