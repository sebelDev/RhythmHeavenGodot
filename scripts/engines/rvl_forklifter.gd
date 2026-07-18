## Game engine of Fork Lifter (Wii)
class_name RvlForkLifter extends GameEngine

enum FoodType {PEA, BURGER_TOP, BURGER_MIDDLE, BURGER_BOTTOM}

@onready var flick_sound: AudioStreamPlayer = $FlickSound
@onready var whoosh_sound: AudioStreamPlayer = $WhooshSound
@onready var boing: AudioStreamPlayer = $Boing
@onready var stab_sound: AudioStreamPlayer = $StabSound
@onready var smack_sound: AudioStreamPlayer = $SmackSound

@onready var fork_animator: AnimationPlayer = $ForkAnimator
@onready var hand_animator: AnimationPlayer = $HandAnimator

var inputs: PackedInt32Array = []

## Flicks a food item, to be stabbed after 2 beats
func flick_food(tick: int, type: FoodType):
	
	hand_animator.stop()
	hand_animator.play("flick%s" % type)
	
	flick_sound.play()
	inputs.append(tick + 96)


## Readies the finger with a specified food.
func ready_finger(type: FoodType):
	
	hand_animator.stop()
	hand_animator.play("ready%s" % type)


func _process(_delta: float) -> void:
	
	for tick in inputs:
		
		if root.metronome.tick > tick + root.leniency:
			print("Missed")
			inputs.erase(tick)
	
	if Input.is_action_just_pressed("a"):
		
		fork_animator.stop()
		fork_animator.play("fork")
		
		var ghost = true
		
		for tick in inputs:
			var diff = root.metronome.tick - tick
			
			# Made it!
			if abs(diff) <= root.leniency:
				ghost = false
				inputs.erase(tick)
				stab_sound.play()
			elif abs(diff) <= root.barely:
				ghost = false
				inputs.erase(tick)
				boing.play()
				print("Slip ", sign(diff))
			
			print(diff)
		
		if ghost:
			smack_sound.play()
		
		whoosh_sound.play()
