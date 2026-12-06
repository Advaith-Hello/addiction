extends Area2D

@export var pump = Area2D

@export var speed = 10.0
@export var pumpEficacy = 20.0

#func _ready() -> void:
	# $CollisionShape2D.global_position.x = global_position.distance_to(pump.global_position)

func _on_area_shape_entered(_area_rid: RID, area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	if area.is_in_group("TopPump"):
		Globals.balloon_air += pumpEficacy

func _process(delta: float) -> void:
	Globals.balloon_air = min(Globals.MAX_BALOON_AIR, Globals.balloon_air)
	Globals.balloon_air = max(-Globals.MAX_BALOON_AIR, Globals.balloon_air)
	
	Globals.balloon_air -= speed * delta
