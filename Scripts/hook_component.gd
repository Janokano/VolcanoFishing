class_name HookComponent
extends Area2D

var caught_fish: Array[Fish]

func _on_body_entered(body: Node2D) -> void:
	if body is Fish:
		body.hooked = true
		caught_fish.append(body)

func move_caught_fish():
	for fih in caught_fish:
		fih.global_position = global_position + Vector2(-10, 10)
