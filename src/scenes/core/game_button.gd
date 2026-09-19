extends Button

@export var game: GameMetadata

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	text = game.name


func _on_pressed() -> void:
	
	Global.game_to_load = game
	get_tree().change_scene_to_file("res://src/scenes/core/instance.tscn")
