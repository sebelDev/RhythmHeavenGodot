class_name XciHoopTrundling extends GameEngine

@onready var ghost_jump: AudioStreamPlayer = $Sounds/GhostJump
@onready var whoosh: AudioStreamPlayer = $Sounds/Whoosh

@onready var trundlorb_sounds: Array[AudioStreamPlayer] = [
	$Sounds/Pa,
	$Sounds/Pi,
	$Sounds/Pu,
	$Sounds/Pe,
]

@onready var miss_hit: AudioStreamPlayer = $Sounds/MissHit

## Player's sound
@onready var po: AudioStreamPlayer = $Sounds/Po
@onready var voice_hit_0: AudioStreamPlayer = $Sounds/VoiceHit0
@onready var miss_touch: AudioStreamPlayer = $Sounds/MissTouch
@onready var cough: AudioStreamPlayer = $Sounds/Cough

@onready var jump_just: AudioStreamPlayer = $Sounds/JumpJust
@onready var jump_com: AudioStreamPlayer = $Sounds/JumpCom

var inputs: PackedInt64Array = []

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("a") and accept_inputs:
		
		var ghost = true
		for i in inputs:
			
			@warning_ignore("narrowing_conversion")
			
			var result = AccuracyManager.get_input_result(root.metronome.tick, i)
			
			if result != AccuracyManager.GHOST_INPUT:
				
				print(result)
				ghost = false
				inputs.erase(i)
				
				if abs(result) < 2:
					po.play()
					jump_just.play()
					AccuracyManager.accurate_input.emit(result)
				else:
					AccuracyManager.perfect_loss.emit()
					ghost_jump.play()
					# Play barely sound after
					root.metronome.schedule_callable(root.metronome.tick + 24, miss_touch.play)
					root.metronome.schedule_callable(root.metronome.tick + 24, cough.play)
		
		if ghost:
			AccuracyManager.perfect_loss.emit()
			ghost_jump.play()
	
	
	for i in inputs:
		
		if root.metronome.tick > i + AccuracyManager.barely:
			inputs.erase(i)
			miss_hit.play()
			voice_hit_0.play()
			return


func spawn_cue(current_tick: int) -> void:
	
	whoosh.play()
	
	# Pa pi pu pe po!
	var i = 2
	for sound in trundlorb_sounds:
		root.metronome.schedule_callable(current_tick + (i * 24), sound.play)
		root.metronome.schedule_callable(current_tick + (i * 24), jump_com.play)
		i += 1
	
	inputs.append(current_tick + (i * 24))
