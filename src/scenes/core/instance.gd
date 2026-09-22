class_name GameRoot extends Node

@onready var metronome: Metronome = $Metronome
@onready var input_tracker: InputTracker = $InputTracker
@onready var controller: Controller = $Controller
@export var game_meta: GameMetadata
@onready var song: AudioStreamPlayer = $Song
@onready var ff_indicator: Label = $FFIndicator

@onready var main_viewport_container: SubViewportContainer = $MainViewportContainer


func _ready() -> void:
	
	game_meta = Global.game_to_load
	
	song.stream = game_meta.wavmark.song
	metronome.wavmark = game_meta.wavmark
	
	var chart: Chart = game_meta.chart.new(self)
	chart.setup()
	
	song.play()
	await chart.run()


func start() -> void:
	
	pass


func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("pause"):
		get_tree().change_scene_to_file("res://src/scenes/core/title.tscn")
	
	if Input.is_action_pressed("fastforward"):
		song.pitch_scale += 0.1
		ff_indicator.visible = true
		ff_indicator.text = "x%s speed" % song.pitch_scale
	else:
		ff_indicator.visible = false
		song.pitch_scale = 1.0
