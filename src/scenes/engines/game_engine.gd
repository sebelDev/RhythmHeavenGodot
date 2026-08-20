class_name GameEngine extends Node

enum GameConsole {WII, SWITCH, DS3}

var root: Game

var accept_inputs := true

@export var console: GameConsole

## For testing if the charting can call functions
func test() -> void:
	
	print("testing testing hello?")


## Function for controlling inputs. Controlled by [member accept_inputs] 
## FYI this is called BEFORE [method engine_process]
func handle_inputs() -> void:
	
	pass


## Function that runs every frame.
func engine_process() -> void:
	
	pass


func _process(delta: float) -> void:
	
	if accept_inputs:
		handle_inputs()
	
	engine_process()
