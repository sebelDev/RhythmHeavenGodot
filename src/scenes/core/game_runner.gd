## Runs.. a rhythm game... oh wow
class_name Game extends Node

const VIEWPORT_SIZE_FEVER := Vector2(834, 456)
const VIEWPORT_SIZE_GROOVE := Vector2(1920, 1080)
const VIEWPORT_SIZE_MEGAMIX := Vector2(200, 240)

const SCREEN_SIZES = {
	GameEngine.GameConsole.WII: VIEWPORT_SIZE_FEVER,
	GameEngine.GameConsole.SWITCH: VIEWPORT_SIZE_GROOVE
}

@onready var song: AudioStreamPlayer = $Song
@onready var beep: AudioStreamPlayer = $Beep

@onready var viewport: SubViewport = $SubViewportContainer/SubViewport

@onready var metronome: Metronome = $Metronome
@onready var input_tracker: Node = $InputTracker

var viewports: Array[SubViewportContainer] = []

@export var chart_script: Script
@export var song_stream: AudioStream

func start() -> void:
	
	song.stream = song_stream
	song.play()
	
	# TODO: make a different object handle chart loading and executing to make the game more self-contained
	if chart_script != null and song_stream != null:
		var chart = chart_script.new(self)
		
		chart.initialise_game()
		metronome.bpm = chart.bpm
		await chart.run()


func load_engine(scene_path: String) -> GameEngine:
	
	var packed = ResourceLoader.load(scene_path) as PackedScene
	var engine = packed.instantiate()
	engine.root = self
	
	return engine


func create_viewport(size := VIEWPORT_SIZE_FEVER) -> SubViewportContainer:
	
	var container = SubViewportContainer.new()
	var subview = SubViewport.new()
	
	add_child(container)
	container.add_child(subview)
	
	subview.size_2d_override_stretch = true
	subview.size_2d_override = size
	subview.name = "SubViewport"
	
	container.stretch = true
	container.size.x = ProjectSettings.get_setting("display/window/size/viewport_width")
	container.size.y = ProjectSettings.get_setting("display/window/size/viewport_height")
	
	viewports.append(container)
	
	return container


func _input(event: InputEvent) -> void:
	
	if event.is_action_pressed("fastforward"):
		song.pitch_scale = 3.0
	elif event.is_action_released("fastforward"):
		song.pitch_scale = 1.0
