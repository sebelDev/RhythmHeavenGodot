## Instructs. This script is meant to be
@abstract class_name Chart extends RefCounted

var root: Game
var metronome: Metronome

var tree: SceneTree

## The current tick of execution. Tracked manually to avoid desyncs
var current_tick: int = 0

## What BPM to run thesong at
var bpm: float

func _init(r_root) -> void:
	
	root = r_root
	metronome = root.metronome
	
	tree = root.get_tree()


## Asynchronous function. Rests until a certain time in ticks
func rest_until(tick: int) -> void:
	
	while metronome.tick < tick:
		await tree.process_frame
	
	current_tick = tick


## Asynchronous function. Rests for a certain amount of time in ticks
func rest(duration: int) -> void:
	
	var complete_tick: int = current_tick + duration
	
	while metronome.tick < complete_tick:
		await tree.process_frame
	
	current_tick = complete_tick


## Load stuff? Set the BPM.
@abstract func initialise_game()

## A
@abstract func run() -> void
