class_name InputComponent
extends Node


func check_vertical():
	var vertical_axis = Input.get_axis("Up","Down")
	return vertical_axis

func check_horizontal():
	var horizontal_axis = Input.get_axis("Left", "Right")
	return horizontal_axis


func check_reel() -> bool:
	var reel = Input.is_action_pressed("Reel")
	return reel
