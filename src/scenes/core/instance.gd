extends Node

@onready var metronome: Metronome = $Metronome
@onready var input_tracker: InputTracker = $InputTracker

@onready var main_viewport_container: SubViewportContainer = $MainViewportContainer

func _ready() -> void:
	
	var engine = load("uid://rdxcyf6rjxk5").instantiate()
	main_viewport_container.viewport.add_child(engine)
