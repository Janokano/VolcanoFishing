extends CharacterBody2D


var direction: int = 1
@export var speed: float
var scale_range := Vector2(1,3.0)

func _ready() -> void:
	var scale_change = randf_range(scale_range.x,scale_range.y)
	print(scale_change)
	scale = Vector2(scale_change, scale_change)
