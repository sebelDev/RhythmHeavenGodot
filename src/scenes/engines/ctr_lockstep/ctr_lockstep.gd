class_name CtrLockstep extends GameEngine

@onready var s_boing: AudioStreamPlayer = $Sounds/Boing
@onready var s_miss: AudioStreamPlayer = $Sounds/Miss
@onready var s_step_left: AudioStreamPlayer = $Sounds/StepLeft
@onready var s_step_right: AudioStreamPlayer = $Sounds/StepRight
@onready var s_cowbell: AudioStreamPlayer = $Sounds/Cowbell

@onready var cue_hai: AudioStreamPlayer = $Sounds/Hai
@onready var cue_huh: AudioStreamPlayer = $Sounds/Huh
@onready var cue_hah: AudioStreamPlayer = $Sounds/Hah
@onready var cue_hoop: AudioStreamPlayer = $Sounds/Hoop

@onready var cue_m: AudioStreamPlayer = $Sounds/M
@onready var cue_ha: AudioStreamPlayer = $Sounds/Ha


## Which side the player is standing on in at
var player_side := 0

## the direction in which all Stepswitchers will step. 
## If dir is 1, it’s offbeat/to the right. If dir is 0, it’s onbeat/to the left.
var direction := -1

func on_miss(cue: InputTracker.Cue) -> void:
	
	if player_side != -1:
		s_miss.play()
		player_side = direction


func cue_response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		print("nice")
		
		if cue.metadata == 0:
			s_step_left.play()
		else:
			s_step_right.play()
		
	else:
		print("Barelie")
		pass


## Sets up a button input for tick
func cue_input(tick: int, type: int) -> void:
	
	var cue = InputTracker.Cue.new(tick, cue_response, on_miss, self)
	cue.metadata = type
	root.input_tracker.cues.append(cue)


func handle_inputs() -> void:
	
	if Input.is_action_just_pressed("a"):
		
		player_side = 0
		var responses = root.input_tracker.process_button_down(["a"])
		
		if responses.size() <= 0:
			
			print("Not even close.")
			s_boing.play()
			return
