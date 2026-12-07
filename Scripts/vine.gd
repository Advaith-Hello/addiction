extends Node2D


const MOVEMENT_LOCATION = 400.0
const SCALE = 1.0

var direction

@onready var left  = $Left
@onready var right = $Right


func _ready() -> void:
	print(direction)
	if direction: right.hide()
	else: left.hide()


func _physics_process(delta: float) -> void:
	global_position.x = lerpf(global_position.x, 
		MOVEMENT_LOCATION, SCALE * delta)
