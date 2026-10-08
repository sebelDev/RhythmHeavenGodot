## Instructs. This script is meant to be
@abstract class_name Chart extends RefCounted

var root: GameRoot

var tree: SceneTree

## The current tick of execution. Tracked manually to avoid desyncs
var current_tick: int = 0

## What BPM to run thesong at
var bpm: float

var preloads: Variant

## The first engine that was loaded. Meant to be set when [method get_first_engine] is called
var first_engine: GameEngine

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


## A.
@abstract func setup()


@abstract func get_first_engine() -> GameEngine


## A
@abstract func run() -> void


func get_result() -> GameResult:
	
	return null
