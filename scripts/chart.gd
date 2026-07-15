## Instructs. This script is meant to be
@abstract class_name Chart extends RefCounted

var root: Game
var metronome: Metronome

var tree: SceneTree

## The current tick of execution. Tracked manually to avoid desyncs
var current_tick: int = 0

func _init(r_root) -> void:
	
	root = r_root
	metronome = root.metronome
	
	tree = root.get_tree()


## Rests for a certain amount of time in ticks
func rest(duration: int) -> void:
	
	var complete_tick: int = current_tick + duration
	
	while metronome.tick < complete_tick:
		await tree.process_frame
	
	current_tick = complete_tick
	print(metronome.tick)


## Load stuff?
@abstract func initialise_game()

## A
@abstract func run() -> void
