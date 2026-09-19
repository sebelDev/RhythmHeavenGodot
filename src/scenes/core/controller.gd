class_name Controller extends Node

@export var enabled := true

func is_action_just_pressed(action: String) -> bool:
	return Input.is_action_just_pressed(action) and enabled


func is_action_pressed(action: String) -> bool:
	
	return Input.is_action_pressed(action) and enabled


func is_action_just_released(action: String) -> bool:
	return Input.is_action_just_released(action) and enabled
