class_name Game extends Node

@onready var song: AudioStreamPlayer = $Song
@onready var beep: AudioStreamPlayer = $Beep

@onready var viewport: SubViewport = $SubViewportContainer/SubViewport

@onready var metronome: Metronome = $Metronome

var leniency := 8
var barely := 12

## The current game engine
var engine: GameEngine

func _ready() -> void:
	
	
	BreadFactory.new().bxcad_to_resource("res://assets/sprites/forklifter/fork.brcad")
	var chart = load("uid://btd3psd7dft8e").new(self)
	
	chart.initialise_game()
	await chart.run()


func change_engine(scene_path: String) -> void:
	
	if engine != null:
		engine.queue_free()
		engine = null
	
	var packed = ResourceLoader.load(scene_path)
	engine = packed.instantiate()
	engine.root = self
	viewport.add_child(engine)
