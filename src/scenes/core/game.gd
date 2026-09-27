extends Node

@onready var game_root: GameRoot = $GameRoot

func _ready() -> void:
	
	game_root.game_meta = Global.game_to_load
	game_root.start()
