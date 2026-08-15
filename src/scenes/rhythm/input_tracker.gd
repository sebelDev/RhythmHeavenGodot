extends Node

var ace := 4
var just := 8
var barely := 12

var cues: Array[Cue]

class Cue extends RefCounted:
	
	enum InputType {Press, Hold, Release}
	
	var type: InputType
	var tick: int
	var accept_ghost := true
	
	var c_success: Callable
	var c_barely: Callable
	var c_miss: Callable
	
	func get_result(current_tick: int) -> int:
		
		return 0
	
