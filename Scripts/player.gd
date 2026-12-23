extends CharacterBody2D

#Obj references
@export var input_component: InputComponent
@export var move_component: MoveComponent

#Variables
@export var horizontal_speed = 450
@export var vertical_speed = 400


func _physics_process(delta: float) -> void:
	#check inputs
	var vertical_input = input_component.check_vertical()
	var horizontal_input = input_component.check_horizontal()
	
	velocity = move_component.calculate_velocity(horizontal_input, vertical_input, velocity, delta)
	
	move_and_slide()
