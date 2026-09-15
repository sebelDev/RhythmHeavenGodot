class_name InputTracker extends Node

## Emitted when the player does a missed action that should lose a perfect
signal perfect_loss

## Emitted by game engines when an accurate input is made
signal accurate_input(result: int)

const GHOST_INPUT = 99

@export var metronome: Metronome

## Timing windows
var ace: int = 4
var just_0: int = 8
var just_1: int = 10
var barely: int = 12

## Cues currently in line
var cues: Array[Cue]

## If true, no inputs the user makes will go through.
## Useful for remixes when transitioning from a Keep the Beat game without a stop cue.
## Also sometimes engines may want control over this for cooldowns and stuff
var inputs_disabled := false

## Represents a future input that is supposd to be made
class Cue extends RefCounted:
	
	## Hold until means the input can be held or released when the timing window is met.
	## (e.g. rhythm tweezers long hairs, can do cans)
	enum InputType {PRESS, RELEASE, HOLDUNTIL}
	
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
	
	## Which action are currently needed to be pressed
	var actions_left: PackedStringArray = ["a"]
	
	## The callable to call when this input is responded to. Expected to take the result as an argument.
	var callback_response: Callable
	
	## The callable to call when this input isn't met at all
	var callback_miss: Callable
	
	## When an input with more than one button is missed, however at least one button was pressed.
	## Does not apply to cues that only require one button
	## E.g. A+B
	var callback_fail: Callable
	
	## The engine this cue came from.
	var engine
	
	## Extra information
	var metadata: Variant
	
	func _init(t_tick: int, c_response: Callable, c_miss: Callable, e_engine, c_fail: Callable, t_type := Cue.InputType.PRESS, a_actions: PackedStringArray = ["a"], a_accept_ghost := false, l_label := "Cue") -> void:
		
		tick = t_tick
		callback_response = c_response
		callback_miss = c_miss
		callback_fail = c_fail
		engine = e_engine
		
		type = t_type
		actions = a_actions
		accept_ghost = a_accept_ghost
		label = l_label
	
	
	func get_result(current_tick: int, tracker: InputTracker) -> int:
		
		# Positive if late. Negative if early
		var diff = current_tick - tick
		
		# Made it!
		if abs(diff) <= tracker.ace:
			return 0
		elif abs(diff) <= tracker.just_0:
			return 1 * sign(diff)
		elif abs(diff) <= tracker.just_1:
			return 2 * sign(diff)
		elif abs(diff) <= tracker.barely:
			return 3 * sign(diff)
		
		# A.
		if accept_ghost:
			return 3 * sign(diff)
		
		# The input didn't make it within any timing windows
		return GHOST_INPUT


## Delete all missed/invalid cues
func cleanup_cues(current_tick: int) -> void:
	
	for cue in cues:
		
		if not is_instance_valid(cue.engine):
			print("Erased invalid %s cue for tick %s" % [cue.label, cue.tick])
			cues.erase(cue)
			continue
		
		if current_tick > cue.tick + barely:
			print("Missed %s cue for tick %s" % [cue.label, cue.tick])
			cues.erase(cue)
			
			if cue.callback_miss != null:
				cue.callback_miss.call(cue)
			
			continue


## Acts as if the button was just pressed. Returns cues that were responded to.
func process_button_down(action: String) -> Array[Cue]:
	
	if inputs_disabled:
		return []
	
	var responses: Array[Cue] = []
	
	for cue in cues:
		
		if not is_instance_valid(cue.engine):
			print("Erased invalid %s cue for tick %s" % [cue.label, cue.tick])
			cues.erase(cue)
			continue
		
		if cue.type != cue.InputType.PRESS:
			continue
		
		if action not in cue.actions:
			continue
		
		var result = cue.get_result(metronome.tick, self)
		
		if result == GHOST_INPUT:
			continue
		
		cue.actions_left.erase(action)
		
		if len(cue.actions_left) <= 0:
			responses.append(cue)
			cue.callback_response.call(cue, result)
			cues.erase(cue)
	
	return responses


func process_button_up(action: String) -> Array[Cue]:
	
	if inputs_disabled:
		return []
	
	return []


func _process(_delta: float) -> void:
	
	if metronome == null:
		return
	
	cleanup_cues(metronome.tick)
	
	if inputs_disabled:
		return
