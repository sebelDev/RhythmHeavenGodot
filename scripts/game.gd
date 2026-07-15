class_name Game extends Node

@onready var song: AudioStreamPlayer = $Song
@onready var beep: AudioStreamPlayer = $Beep

@onready var sub_viewport: SubViewport = $SubViewportContainer/SubViewport

@onready var metronome: Metronome = $Metronome

var last_beat := 0.0

## The current game engine
var engine: GameEngine

func _ready() -> void:
	
	var chart = load("uid://btd3psd7dft8e").new(self)
	
	chart.initialise_game()
	chart.run()


func change_engine(scene_path: String) -> void:
	
	if engine != null:
		engine.queue_free()
		engine = null
	
	var packed = ResourceLoader.load(scene_path)
	engine = packed.instantiate()
	engine.root = self
	sub_viewport.add_child(engine)
