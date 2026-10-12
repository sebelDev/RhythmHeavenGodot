## The scene that contains the game root and pause menu.

## Starts the game after the timer and loads the title after it's over

extends Node

@onready var game_root: GameRoot = $GameRoot
@onready var pause_menu: CanvasLayer = $PauseMenu

func _on_game_root_complete() -> void:
	
	# Go to the title after the game is done
	print(game_root.input_tracker.input_results)
	
	pause_menu.can_pause = false
	Global.cut_to_title()


func _on_start_timer_timeout() -> void:
	
	# start the correct game.
	game_root.start()
	pause_menu.can_pause = true


func _ready() -> void:
	
	# load the correct game
	game_root.game_meta = Global.game_to_load
	game_root.setup()
	
	$StartTimer.start(game_root.game_meta.seconds_before_start)
