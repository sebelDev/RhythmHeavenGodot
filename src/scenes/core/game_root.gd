## The scene that runs a rhythm game.
class_name GameRoot extends Node

## Emitted when the song is finished
signal complete

@export var game_meta: GameMetadata
@export var features: Dictionary[String, bool] = {
	"perfect": false,
	"endless": false,
	"remix": false,
}

@onready var metronome: Metronome = $Metronome
@onready var input_tracker: InputTracker = $InputTracker

@onready var song: AudioStreamPlayer = $Song
@onready var ff_indicator: Label = $FFIndicator

@onready var main_viewport_container: SubViewportContainer = $MainViewportContainer


func _ready() -> void:
	
	$Debug.visible = OS.has_feature("debug") and $Debug.visible


func start() -> void:
	
	song.stream = game_meta.wavmark.song
	metronome.wavmark = game_meta.wavmark
	
	for f in game_meta.features:
		features[f] = true
	
	$Debug.text = "Features: " + str(game_meta.features)
	
	metronome.process_mode = Node.PROCESS_MODE_INHERIT
	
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


func _on_input_tracker_perfect_loss() -> void:
	
	if features.get("perfect"):
		$PerfectLoss.play()
