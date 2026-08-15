extends Node

@onready var main_game: Game = $MainGame
@onready var pause_menu: CanvasLayer = $PauseMenu

var paused := false:
	set(value):
		paused = value
		pause_menu.visible = paused
		get_tree().paused = paused


func _ready() -> void:
	
	main_game.song_stream = Global.current_song_stream
	main_game.chart_script = Global.current_chart_script
	await main_game.start()


func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("pause"):
		paused = not paused


func _on_pause_menu_unpause() -> void:
	paused = false


func _exit_tree() -> void:
	
	get_tree().paused = false
