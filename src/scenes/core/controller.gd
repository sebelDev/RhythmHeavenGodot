class_name Controller extends Node

## Which actions will be held down for the touchscreen
const TOUCHSCREEN_ACTIONS = ["a"]

## Mouse velocity required for a flick to happen
const FLICK_VELOCITY: float = 600.0

@export var enabled := true
@export var allow_touchscreen := true

## Actions in this list will be treated as if they are not pressed
@export var disabled_actions: PackedStringArray = []

func is_action_just_pressed(action: String) -> bool:
	return Input.is_action_just_pressed(action) and enabled and action not in disabled_actions


func is_action_pressed(action: String) -> bool:
	
	return Input.is_action_pressed(action) and enabled and action not in disabled_actions


func is_action_just_released(action: String) -> bool:
	return Input.is_action_just_released(action) and enabled and action not in disabled_actions


func is_touchscreen_down() -> bool:
	
	if not allow_touchscreen:
		return false
	
	for action in TOUCHSCREEN_ACTIONS:
		if Input.is_action_pressed(action):
			return true
	
	return false


func is_touchscreen_just_released() -> bool:
	
	if not allow_touchscreen:
		return false
	
	for action in TOUCHSCREEN_ACTIONS:
		if Input.is_action_just_released(action):
			return true
	
	return false


## TODO: get a better name for this variable
func is_last_movement_a_flick() -> bool:
	
	return Input.get_last_mouse_velocity().length() >= FLICK_VELOCITY


func is_touchscreen_just_flicked() -> bool:
	
	return is_last_movement_a_flick() and is_touchscreen_just_released() and allow_touchscreen
