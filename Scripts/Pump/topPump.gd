extends Area2D

@export var base: Area2D

var ORIGINAL_POS: float = 0

var is_dragging: bool = false
var follow_speed: float = 15.0 

func _ready() -> void:
	ORIGINAL_POS = global_position.y

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("leftClick"):
		is_dragging = true

func _input(event: InputEvent) -> void:
	if event.is_action_released("leftClick"):
		is_dragging = false

func _process(delta: float) -> void:
	if is_dragging:
		global_position.y = lerpf(global_position.y, get_global_mouse_position().y, follow_speed * delta)
		global_position.y = min(global_position.y, base.global_position.y)
		global_position.y = max(global_position.y, ORIGINAL_POS)
