extends Node

## Emitted when the player does a missed action that should lose a perfect
signal perfect_loss

## Emitted by game engines when an accurate input is made
signal accurate_input(result: int)

const GHOST_INPUT = 99

var ace := 4
var leniency := 8
var barely := 12

## Checks the difference between [param current_tick] and [param input_tick] to calculate a result
func get_input_result(current_tick: int, input_tick: int) -> int:
	
	# Positive if late. Negative if early
	var diff = current_tick - input_tick
	
	# Made it!
	if abs(diff) <= ace:
		
		return 0
		
	elif abs(diff) <= leniency:
		
		return 1 * sign(diff)
		
	elif abs(diff) <= barely:
		
		return 3 * sign(diff)
	
	# The input didn't make it within any timing windows
	return GHOST_INPUT
