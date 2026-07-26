extends Button

@export var chart: Script
@export var song: AudioStream

func _on_pressed() -> void:
	
	print(chart, song)
	Global.load_game.call_deferred(chart, song)
