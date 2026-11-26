## Instructs. This script is meant to be
@abstract class_name Chart extends RefCounted

var root: GameRoot

var tree: SceneTree

## The current tick of execution.[br]Tracked manually to avoid desyncs
var current_tick: int = 0

## Value to be set and stored before running.
var preloads: Variant

## The filepath to the scene of the first engine that should appear in this chart.[br]
## The engine will be loaded before the chart runs. It will also automatically be parented to the [GameRoot]'s main [SubViewportContainer].[br]
## Do not change if an engine is not to be loaded.
var first_engine: String = ""

func _init(r_root) -> void:
	
	root = r_root
	tree = root.get_tree()


## Asynchronous function. Rests until a certain time in ticks
func rest_until(tick: int) -> void:
	
	while root.metronome.tick < tick:
		await tree.process_frame
	
	current_tick = tick


## Asynchronous function. Rests for a certain amount of time in ticks
func rest(duration: int) -> void:
	
	var complete_tick: int = current_tick + duration
	
	await rest_until(complete_tick)


## Asynchronous function. This function is for if you don't know your 48 times tables. I don't
func rest_b(beats: int) -> void:
	
	var complete_tick: int = current_tick + (beats * 48)
	await rest_until(complete_tick)


func rest_until_b(beat: int) -> void:
	
	var complete_tick: int = (beat * 48)
	await rest_until(complete_tick)


## Code to be executed before [method run] is called. Typically used to set [member preloads]
func setup():
	
	pass


## The chart.
@abstract func run(engine: GameEngine = null) -> void


func get_result() -> GameResult:
	
	return null
