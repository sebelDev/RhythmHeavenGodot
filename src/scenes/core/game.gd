extends Node

@onready var game_root: GameRoot = $GameRoot
@onready var pause_menu: CanvasLayer = $PauseMenu

func _ready() -> void:
	
	game_root.game_meta = Global.game_to_load
	game_root.start()
	pause_menu.can_pause = true
	


func _on_game_root_complete() -> void:
	
	print(game_root.input_tracker.input_results)
	
	pause_menu.can_pause = false
	Global.cut_to_title()
