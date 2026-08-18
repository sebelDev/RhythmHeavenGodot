class_name CtrLockstep extends GameEngine

@onready var s_boing: AudioStreamPlayer = $Sounds/Boing
@onready var s_miss: AudioStreamPlayer = $Sounds/Miss

## Which side the player is standing on in at
var player_side := 0


func on_miss(cue: InputTracker.Cue) -> void:
	
	if player_side != -1:
		s_miss.play()


func cue_input(time: int, type: int) -> void:
	
	pass#root.input_tracker


func handle_inputs() -> void:
	
	if Input.is_action_just_pressed("a"):
		
		var responses = root.input_tracker.process_button_down(["a"])
		
		if responses.size() <= 0:
			s_boing.play()
			return
