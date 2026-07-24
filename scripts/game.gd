class_name Game extends Node

const VIEWPORT_SIZE_WII := Vector2(834, 456)

@onready var song: AudioStreamPlayer = $Song
@onready var beep: AudioStreamPlayer = $Beep

@onready var viewport: SubViewport = $SubViewportContainer/SubViewport

@onready var metronome: Metronome = $Metronome

var viewports: Array[SubViewportContainer] = []

## The current game engine
var engine: GameEngine

func _ready() -> void:
	
	#BreadFactory.new().bxcad_to_resource("res://assets/sprites/forklifter/fork.brcad")
	var chart = load("uid://btd3psd7dft8e").new(self)
	
	chart.initialise_game()
	await chart.run()


func load_engine(scene_path: String) -> GameEngine:
	
	var packed = ResourceLoader.load(scene_path)
	engine = packed.instantiate()
	engine.root = self
	
	return engine


func create_viewport() -> SubViewportContainer:
	
	var container = SubViewportContainer.new()
	var subview = SubViewport.new()
	
	subview.size_2d_override_stretch = true
	subview.size_2d_override = VIEWPORT_SIZE_WII
	
	container.stretch = true
	container.add_child(subview)
	
	viewports.append(container)
	add_child(container)
	
	return container


func change_engine(scene_path: String) -> void:
	
	if engine != null:
		engine.queue_free()
		engine = null
	
	var packed = ResourceLoader.load(scene_path)
	engine = packed.instantiate()
	engine.root = self
	viewport.add_child(engine)
