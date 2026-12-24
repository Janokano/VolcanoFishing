class_name SwimComponent
extends Node

@export var speed: float
@export var y_speed_range: Vector2
@export var travel_time_range: Vector2

var direction: int 
var y_speed: float
var travel_time: float

func _ready() -> void:
	while direction == 0:
		direction = sign(randf_range(-1,1))
	flip()

func calculate_swim(velocity: Vector2, delta) -> Vector2:
	velocity.x = speed * direction
	velocity.y = y_speed
	
	if travel_time > 0:
		travel_time -= delta * 10
	else:
		flip()
	
	return velocity


func flip():
	direction = -direction
	travel_time = randf_range(travel_time_range.x, travel_time_range.y)
	print(travel_time)
	y_speed = randf_range(y_speed_range.x, y_speed_range.y)
