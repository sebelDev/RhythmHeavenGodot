class_name RvlClappyTrio extends GameEngine

@export var clappers: Array[Node2D] = []

@onready var boing: AudioStreamPlayer = $Sounds/Boing
@onready var clap: AudioStreamPlayer = $Sounds/Clap
@onready var ready_sound: AudioStreamPlayer = $Sounds/Ready

## What input the player is supposed to clap on
var next_clap: int = 100

## does the clap animation and sound effects for a single member of the trio. 
## [param num] is the number of the member to do the clap animation for, from left to right starting at 0. 
## Note that the player’s member is unaffected by this operation.
func single_clap(num: int) -> void:
	
	clappers[num].animator.play("clap")
	clap.play()


func ready_cue(determined := false) -> void:
	
	ready_sound.play()
	
	for c in clappers:
		
		if determined:
			c.animator.play("determined")
		else:
			c.animator.play("ready")


## After 2*time ticks, the player has to press the A button to clap.
func async_cue_input(chart: Chart, current_tick: int, time: int) -> void:
	
	next_clap = current_tick + time * 2
	for i in 2:
		single_clap(i)
		await chart.rest(time)


## does the beat animation for the clappy trio (head bob).
func beat_animation() -> void:
	
	for c in clappers:
		c.animator.play("bop")


func _process(_delta: float) -> void:
	
	if Input.is_action_just_pressed("a"):
		
		var result = AccuracyManager.get_input_result(root.metronome.tick, next_clap)
		
		clappers[2].animator.stop()
		if abs(result) > 2:
			clappers[2].animator.play("ghostclap")
			boing.play()
		else:
			clappers[2].animator.play("clap")
			clap.play()
