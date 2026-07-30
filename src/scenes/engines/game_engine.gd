class_name GameEngine extends Node

enum GameConsole {WII, SWITCH}

var root: Game

var accept_inputs := true

@export var console: GameConsole

## For testing if the charting can call functions
func test() -> void:
	
	print("testing testing hello?")
