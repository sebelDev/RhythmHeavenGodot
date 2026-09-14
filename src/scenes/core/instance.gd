class_name GameRoot extends Node

@onready var metronome: Metronome = $Metronome
@onready var input_tracker: InputTracker = $InputTracker
@onready var controller: Controller = $Controller
@export var game_meta: GameMetadata
@onready var song: AudioStreamPlayer = $Song

@onready var main_viewport_container: SubViewportContainer = $MainViewportContainer


func _ready() -> void:
	
	song.stream = game_meta.bgm
	metronome.wavmark = game_meta.wavmark
	
	var chart: Chart = game_meta.chart.new(self)
	chart.setup()
	
	song.play()
	await chart.run()


func start() -> void:
	
	pass
