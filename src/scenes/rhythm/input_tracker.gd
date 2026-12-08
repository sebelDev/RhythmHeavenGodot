## A node that keeps track of inputs the player is supposed to make.
## The purpose of this is to handle the common logic behind most input handling while still giving game engines a good amount of control.
## For special cases that require more complex conditions (e.g. Packing Pests), this does not need to be used.
## This node can be properly used by creating a Cue object and adding it to [member cues].
class_name InputTracker extends Node

## Emitted when the player does a missed action that should lose a perfect.[br]
## If the skill star is on a following input, it will be cancelled when this is emitted.[br]
## While this object could automatically call it when cues are missed, game engines are instead given full control due to the following special cases:[br]
## - Lockstep (DS) does not break perfects for slip (barely) inputs[br]
## - Synchro Wings (Switch) only breaks perfects at the end of the term and not immediately after a miss[br]
## Uhh that's not a lot but STILL.
signal perfect_loss

## Emitted by game engines when an accurate input is made. Used for skill star detection
signal accurate_input(result: int, tick: int)

## Which value to return as a result for inputs that are not met by the timing window
const GHOST_INPUT = 99

## Which metronome to base ALL TIMING off of.
@export var metronome: Metronome

## Ranking code
var input_results: Dictionary[String, PackedInt32Array]
var current_criteria: String = "basic"

## The amount of unnecessary inputs the player has made. (Currently only increased by Groove games)
var mash: int = 0

## Timing windows. Result will be 0.
var ace: int = 4

## Slightly to the right/left in the Megamix Timing Display. Result will be ±1
var just_0: int = 6

## Noticeably to the right/left in the Megamix Timing Display. Result will be ±2
var just_1: int = 8

## Slip input. Result will be ±3
var barely: int = 12

## Cues that are waiting to be processed.
var cues: Array[Cue]

## If true, no inputs the user makes will go through.
## Useful for remixes when transitioning from a Keep the Beat game without a stop cue.
## Also sometimes engines may want control over this for cooldowns and stuff
var inputs_disabled := false

## Which tick the skill star started
var skillstar_start: int = -1

## ## Which tick the skill star will be collected
var skillstar_end: int = -1

var is_skillstar_collected := false
var is_collecting_skillstar := false

## Represents a future input that is supposd to be made
class Cue extends RefCounted:
	
	enum InputType {PRESS, RELEASE}
	
	## A label for this cue for debugging purposes
	var label: String = "Cue"
	
	## Whether this is a press or release input.
	var type: InputType
	
	## Only applies to release inputs.
	## Means this input will be treated as an ace if the middle of its timing window is passed
	## (e.g. rhythm tweezers long hairs, can do cans)
	## However, if released too early, it will just act like a regular release input
	var auto_release := false
	
	## What tick this cue is supposed to be responded to on
	var tick: int
	
	## Whether this cue can be responded to by any input outside the window or not. 
	## This should always be true for release inputs.
	var accept_ghost := false
	
	## A cue is satisfied if the player pressed the right button(s) during the timing window, slip input or accurately.[br]
	## The InputTracker node deletes satisfied cues AFTER their timing windows have passed and not immediately after they are satisfied [br]
	## to allow game engines to cancel their satisfaction afterwards. (mainly Wii games which have mutually exclusive A+B and A actions)
	var satisfied := false
	
	var failed := false
	
	## Which actions are necessary to be inputted.
	## This does not need to use real action names as game engines handle which inputs are sent to this node.
	## Putting multiple will work like Groove games such as High Five Fever and Crab Snacks where 2 actions of 2 buttons must be done at the same time, instead of 1 action controlled by 2 buttons like Packing Pests.
	var actions: PackedStringArray = ["a"]
	
	## Which actions need to be pressed before the input can be met
	var actions_left: PackedStringArray = ["a"]
	
	## The callable to call when this input is responded to. Expected to take the [Cue] and result (int) as arguments.
	var callback_response: Callable
	
	## The callable to call when this input has been responded to but is later cancelled. Takes the [Cue] object as an argument.
	var callback_response_cancel: Callable
	
	## The callable to call when this input isn't met at all. Takes the [Cue] as an argument
	var callback_miss: Callable
	
	## When an input with more than one button is missed, however at least one button was pressed.
	## Does not apply to cues that only require one button
	## E.g. Left+A in Crab Snacks
	var callback_fail: Callable
	
	## The engine this cue came from.
	var engine
	
	## Extra information
	var metadata: Variant
	
	## Results logged for multibutton inputs
	var results: PackedInt32Array = []
	
	func _init(t_tick: int, c_response: Callable, c_miss: Callable, e_engine, t_type := Cue.InputType.PRESS, a_actions: PackedStringArray = ["a"], a_accept_ghost := false, l_label := "Cue") -> void:
		
		tick = t_tick
		callback_response = c_response
		callback_miss = c_miss
		#callback_fail = c_fail
		engine = e_engine
		
		type = t_type
		actions = a_actions
		actions_left = actions.duplicate()
		accept_ghost = a_accept_ghost
		label = l_label
	
	
	## 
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


## Performs relevant operations for undoing effects after treating a cue as satisfied.[br]
## The cue this is called on should have a [member Cue.callback_response_cancel] set.
func undo_cue_satisfy(cue: Cue) -> void:
	
	cue.satisfied = false
	input_results.get_or_add(current_criteria, []).erase(cue.results.get(0))
	
	if not cue.callback_response_cancel.is_null():
		cue.callback_response_cancel.call(cue)


## Delete all missed/invalid cues
func cleanup_cues(current_tick: int) -> void:
	
	for cue in cues:
		
		if not is_instance_valid(cue.engine):
			print("Erased invalid %s cue for tick %s" % [cue.label, cue.tick])
			cues.erase(cue)
			continue
		
		if cue.satisfied and current_tick > cue.tick + barely:
			cues.erase(cue)
			return
		
		# Met
		if cue.type == Cue.InputType.RELEASE and cue.auto_release and current_tick >= cue.tick:
			print("YESSS!!")
			cue.satisfied = true
			cue.callback_response.call(cue, 0)
			cues.erase(cue)
			return
		
		if current_tick > cue.tick + barely:
			print("Missed %s cue for tick %s" % [cue.label, cue.tick])
			cues.erase(cue)
			
			cancel_skill_star()
			
			if cue.callback_miss != null:
				cue.callback_miss.call(cue)
				continue
			
			continue
		
		# Slip multibutton input
		if current_tick > cue.tick + just_1:
			
			if cue.actions.size() > cue.actions_left.size() and cue.actions.size() > 1:
				
				print(cue.actions.size(), cue.actions_left.size())
				print("Multibutton input %s failed" % cue.label)
				if cue.callback_fail != null:
					cue.failed = true
					cue.satisfied = true
					cue.callback_fail.call(cue)
					continue
			
			continue


func get_valid_cues(action: String, engine: GameEngine = null, type: Cue.InputType = Cue.InputType.PRESS) -> Array[Cue]:
	
	var valid: Array[Cue] = []
	
	for cue in cues:
		
		# Cue has been responded to and should be ignored
		if cue.satisfied:
			continue
		
		if not is_instance_valid(cue.engine):
			print("Erased invalid %s cue for tick %s" % [cue.label, cue.tick])
			cues.erase(cue)
			continue
		
		# Check if cue belongs to the given engine, if one is provided
		if engine != null:
			if cue.engine != engine:
				continue
		
		if cue.type != type:
			continue
		
		if action not in cue.actions_left:
			continue
		
		valid.append(cue)
	
	return valid


## Handles events that occur when a cue is responded to by the player depending on accuracy.[br]
## If [param engine] is not provided, games can respond to cues from other ones. Watch out.[br]
## Multiple cues one the same tick can be responded to, but others which technically meet the timing window while still being on different ticks will be ignored.[br]
func process_button(action: String, engine: GameEngine = null, type: Cue.InputType = Cue.InputType.PRESS) -> Array[Cue]:
	
	if inputs_disabled:
		return []
	
	var responses: Array[Cue]
	var tick: int = -1
	
	for cue in get_valid_cues(action, engine, type):
		
		if tick != cue.tick and tick > -1:
			continue
		
		var result = cue.get_result(metronome.tick, self)
		
		if result == GHOST_INPUT:
			continue
		
		tick = cue.tick
		cue.results.append(result)
		cue.actions_left.erase(action)
		
		if len(cue.actions_left) <= 0:
			
			#if len(cue.actions) > 1 and len(cue.results) > 0:
				#print(cue.results)
				#result = min(cue.results)
			
			cue.satisfied = true
			cue.callback_response.call(cue, result)
			
			responses.append(cue)
			input_results.get_or_add(current_criteria, []).append(result)
			
		else:
			print('Input partially met, result ', result)
	
	return responses


func get_cues_of_engine(engine: GameEngine) -> Array[Cue]:
	
	var result: Array[Cue] = []
	
	for c in cues:
		if c.engine == engine:
			result.append(c)
	
	return result


## Returns a list of [Cue]s at [param tick].[br]
## If [param engine] is specified, only cues of that engine will be returned.
func get_cues_at(tick: int, engine: GameEngine = null) -> Array[Cue]:
	
	var result: Array[Cue] = []
	
	for c in cues:
		if c.tick == tick:
			if engine == null or c.engine == engine:
				result.append(c)
				cues.erase(c)
	
	return result


## See [member get_cues_at].
func remove_cues_at(tick: int, engine: GameEngine = null) -> Array[Cue]:
	
	var removed: Array[Cue] = get_cues_at(tick, engine)
	
	for c in removed:
		cues.erase(c)
	
	return removed


## Sets up the skill star to be collected [param after] ticks after [param current_tick]
func set_skill_star(current_tick: int, after: int) -> void:
	
	print("🌟")
	is_collecting_skillstar = true
	skillstar_start = current_tick
	skillstar_end = current_tick + after


func cancel_skill_star() -> void:
	
	if not is_collecting_skillstar:
		return
	
	print("Skill star failed.")
	skillstar_start = -1
	skillstar_end = -1
	is_collecting_skillstar = false


func _process(_delta: float) -> void:
	
	if metronome == null:
		return
	
	cleanup_cues(metronome.tick)
	
	if inputs_disabled:
		return


func _on_accurate_input(result: int, tick: int) -> void:
	
	# Only collect skill star if the input was an ace
	if skillstar_end == tick and is_collecting_skillstar:
		
		if result == 0:
			$SkillStar.play()
			is_skillstar_collected = true
			is_collecting_skillstar = false
			print("⭐ Skill star")
		else:
			# Do not cancel the skill star here because there may be 2 inputs on one tick and the other one can skill be aced.
			# Otherwise if one input is early, the second one which would be an ace won't collect the skill star since it was already cancelled
			# E.g. Catchy Tune
			print("Input was not aced")


func _on_perfect_loss() -> void:
	
	if metronome.tick >= skillstar_start and metronome.tick <= skillstar_end + barely:
		cancel_skill_star()
