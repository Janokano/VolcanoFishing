class_name Fish
extends CharacterBody2D


var direction: int = 1
var hooked: bool = false
@export var speed: float
@export var scale_range := Vector2(1,3.0)

@export var swim_component: SwimComponent
@export var raycast_L: RayCast2D
@export var raycast_R: RayCast2D
@export var sprite: Sprite2D

func _ready() -> void:
	var scale_change = randf_range(scale_range.x,scale_range.y)
	print(scale_change)
	scale = Vector2(scale_change, scale_change)

func _physics_process(delta: float) -> void:
	if hooked:
		return
	
	if raycast_L.get_collider() is StaticBody2D or raycast_R.get_collider() is StaticBody2D:
		swim_component.flip()
	
	velocity = swim_component.calculate_swim(velocity, delta)
	
	if velocity.x > 0:
		sprite.flip_h = true
	elif velocity.x < 0:
		sprite.flip_h = false
	
	move_and_slide()
