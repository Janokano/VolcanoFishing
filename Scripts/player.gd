extends CharacterBody2D

#Obj references
@export var input_component: InputComponent
@export var move_component: MoveComponent
@export var hook_component: HookComponent

#Variables
var x_speed_cap := 600.0
var y_speed_cap := 500.0

func _physics_process(delta: float) -> void:
	hook_component.move_caught_fish()
	
	#check inputs
	var vertical_input = input_component.check_vertical()
	var horizontal_input = input_component.check_horizontal()
	#Calculate movement
	velocity = move_component.calculate_velocity(horizontal_input, vertical_input, velocity, delta)
	
	#Cap Speed
	velocity.x = clampf(velocity.x, -x_speed_cap, x_speed_cap)
	velocity.y = clampf(velocity.y, -y_speed_cap, y_speed_cap)
	move_and_slide()
