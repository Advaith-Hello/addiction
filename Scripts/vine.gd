extends Node2D


const MOVEMENT_LOCATION = 400.0
const SCALE = 1.0

var direction

@onready var left  = $Left
@onready var right = $Right


func _ready() -> void:
	if direction:
		right.hide()
	else:
		left.hide()


func _process(delta: float) -> void:
	var diff = MOVEMENT_LOCATION - global_position.x
	global_position.x += diff * delta * SCALE
