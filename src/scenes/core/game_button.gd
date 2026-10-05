extends Button

@export var game: GameMetadata

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	icon = game.icon
	text = game.name


func _on_pressed() -> void:
	
	Global.cut_to_rhythm_game(game)
	disabled = true
	release_focus()
