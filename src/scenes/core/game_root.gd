## The scene that runs a rhythm game.
## Loads a game, plays its song and runs its chart. And more.[br]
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

@onready var countin_1: AudioStreamPlayer = $Countin1
@onready var countin_2: AudioStreamPlayer = $Countin2
@onready var countin_3: AudioStreamPlayer = $Countin3
@onready var countin_4: AudioStreamPlayer = $Countin4
@onready var countin_go: AudioStreamPlayer = $CountinGo

@onready var cowbell: AudioStreamPlayer = $Cowbell

@onready var woodblock: AudioStreamPlayer = $Woodblock

var chart: Chart
var first_engine: GameEngine

var hud: BaseHUD

var going_for_perfect: bool = false

func _ready() -> void:
	
	$Debug.visible = OS.has_feature("debug") and $Debug.visible


## Loads the first [GameEngine] from the [GameMetadata]'s [Chart] and sets [member features]. Also disables inputs[br][br]
## Called immediately after loading, but before [method start].[br]
func setup() -> void:
	
	print_rich("[br][b]-- Setting up %s (%s) --[/b]" % [game_meta.name, game_meta.id])
	
	for f in game_meta.features:
		features[f] = true
	$Debug.text = "Features: " + str(game_meta.features)
	
	features.set("perfect", true)
	
	hud = game_meta.hud.instantiate() as BaseHUD
	hud.z_index = 10
	add_child(hud)
	
	input_tracker.perfect_loss.connect(func():
		if self.going_for_perfect:
			hud.on_perfect_loss()
			self.going_for_perfect = false
	)
	input_tracker.accurate_input.connect(hud.on_accurate_input)
	
	chart = game_meta.chart.new(self)
	
	# Stop if no engine was set
	if chart.first_engine.is_empty():
		return
	
	# The load function is expected to return a PackedScene
	first_engine = load(chart.first_engine).instantiate()
	first_engine.root = self
	main_viewport_container.viewport.add_child(first_engine)
	main_viewport_container.resize_to_engine(first_engine)
	
	if game_meta.disable_input_on_load:
		first_engine.controller.enabled = false


## Plays the song and runs the chart. Also enables inputs[br][br]
## Called a few seconds after loading and after [method setup] was called.[br]
## If [method setup] was not previously called, this will not work properly.[br]
func start() -> void:
	
	print("Starting song and chart!")
	
	if first_engine != null:
		first_engine.controller.enabled = true
	
	song.stream = game_meta.wavmark.song
	metronome.beats_before_song = game_meta.beats_before_song
	
	metronome.wavmark = game_meta.wavmark
	metronome.process_mode = Node.PROCESS_MODE_INHERIT
	
	if features.get("perfect") == true:
		
		var end_tick: int = game_meta.perfect_end_tick
		
		if end_tick < 0:
			var end_beat = (game_meta.wavmark.song.get_length() / metronome.get_spb()) - 2
			end_tick = end_beat * 48.0
		
		metronome.schedule_callable(game_meta.perfect_start_tick, func():
			hud.start_perfect()
			going_for_perfect = true
		)
		metronome.schedule_callable(end_tick, func():
			
			if self.going_for_perfect:
				hud.end_perfect()
				going_for_perfect = false
			
		)
	
	chart.setup()
	
	await chart.run(first_engine)


func _process(delta: float) -> void:
	
	# Gradually speed up the song if the fast forward action is held. Otherwise, reset the speed
	if Input.is_action_pressed("fastforward"):
		song.pitch_scale += 0.1
		song.pitch_scale = min(song.pitch_scale, 10.0)
		ff_indicator.visible = true
		ff_indicator.text = "x%s speed" % song.pitch_scale
	else:
		ff_indicator.visible = false
		song.pitch_scale = 1.0


func _on_song_finished() -> void:
	
	print("Song complete")
	complete.emit()
