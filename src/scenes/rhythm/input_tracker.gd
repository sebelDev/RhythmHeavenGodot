class_name InputTracker extends Node

@export var metronome: Metronome

var ace := 4
var just := 8
var barely := 12

var cues: Array[Cue]

## If true, no inputs the user makes will go through.
## Useful for remixes when transitioning from a Keep the Beat game without a stop cue.
## Also sometimes engines may want control over this for cooldowns and stuff
var inputs_disabled := false

## Represents a future input that is supposd to be made
class Cue extends RefCounted:
	
	enum InputType {PRESS, HOLD, RELEASE}
	
	## A label for this cue for debugging purposes
	var label: String = "Cue"
	
	var type: InputType
	
	## What tick this cue is supposed to be responded to on
	var tick: int
	
	## Whether this cue can be responded to by any input outside the window or not. 
	## This should always be true for release inputs.
	var accept_ghost := false
	
	## Which actions are necessary to be inputted
	var actions: PackedStringArray = ["a"]
	
	## The callable to call when this input is responded to. Expected to take the result as an argument.
	var callback_response: Callable
	
	## The callable to call when this input isn't met at all
	var callback_miss: Callable
	
	## The engine this cue came from.
	var engine: GameEngine
	
	func _init(t_tick: int, c_response: Callable, c_miss: Callable, e_engine: GameEngine, t_type := Cue.InputType.PRESS, a_actions: PackedStringArray = ["a"], a_accept_ghost := false, l_label := "Cue") -> void:
		
		tick = t_tick
		callback_response = c_response
		callback_miss = c_miss
		engine = e_engine
		
		type = t_type
		actions = a_actions
		accept_ghost = a_accept_ghost
		label = l_label
	
	
	func get_result(current_tick: int) -> int:
		
		return 0


func _process(_delta: float) -> void:
	
	if metronome == null:
		return
	
	# Delete all missed/invalid cues
	for cue in cues:
		
		if not is_instance_valid(cue.engine):
			print("Erased %s cue for tick %s" % [cue.label, cue.tick])
			cues.erase(cue)
			continue
		
		if metronome.tick > cue.tick + barely:
			print("Missed %s cue for tick %s" % [cue.label, cue.tick])
			cues.erase(cue)
			
			if cue.callback_miss != null:
				cue.callback_miss.call(cue)
			
			continue
