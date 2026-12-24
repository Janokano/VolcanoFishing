extends CharacterBody2D

#Obj references
@export var input_component: InputComponent
@export var move_component: MoveComponent

#Variables
@export var horizontal_speed := 450.0
@export var vertical_speed := 400.0
var x_speed_cap := 600.0
var y_speed_cap := 500.0

func _physics_process(delta: float) -> void:
	#check inputs
	var vertical_input = input_component.check_vertical()
	var horizontal_input = input_component.check_horizontal()
	
	velocity = move_component.calculate_velocity(horizontal_input, vertical_input, velocity, delta)
	
	velocity.x = clampf(velocity.x, -x_speed_cap, x_speed_cap)
	velocity.y = clampf(velocity.y, -y_speed_cap, y_speed_cap)
	move_and_slide()
