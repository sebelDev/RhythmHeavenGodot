class_name GameRoot extends Node

## Emitted when the song is finished
signal complete

@export var game_meta: GameMetadata
@export var features: Dictionary[String, bool] = {
	"perfect": false,
	"endless": false,
}

@onready var metronome: Metronome = $Metronome
@onready var input_tracker: InputTracker = $InputTracker

@onready var song: AudioStreamPlayer = $Song
@onready var ff_indicator: Label = $FFIndicator

@onready var main_viewport_container: SubViewportContainer = $MainViewportContainer

func start() -> void:
	
	song.stream = game_meta.wavmark.song
	metronome.wavmark = game_meta.wavmark
	
	var chart: Chart = game_meta.chart.new(self)
	chart.setup()
	
	song.play()
	await chart.run()


func _process(delta: float) -> void:
	
	if Input.is_action_pressed("fastforward"):
		song.pitch_scale += 0.1
		ff_indicator.visible = true
		ff_indicator.text = "x%s speed" % song.pitch_scale
	else:
		ff_indicator.visible = false
		song.pitch_scale = 1.0


func _on_song_finished() -> void:
	complete.emit()
