class_name MoveComponent
extends Node

@export var h_acceleration: float
@export var v_acceleration: float
@export var friction: float
@export var gravity: float
var canMove: bool = true

func calculate_velocity(h_input, v_input, velocity, delta):
	if canMove and h_input:
		velocity.x += h_input * h_acceleration
	else:
		velocity.x = move_toward(velocity.x, 0.0, friction)
	
	velocity.y += gravity
	
	if canMove and v_input:
		velocity.y += v_input * v_acceleration 
	else:
		velocity.y = move_toward(velocity.y, 0.0, friction)
	
	return velocity
