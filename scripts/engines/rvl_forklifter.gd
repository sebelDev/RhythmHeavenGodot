## Game engine of Fork Lifter (Wii)
class_name RvlForkLifter extends GameEngine

enum FoodType {PEA, BURGER_TOP, BURGER_MIDDLE, BURGER_BOTTOM}

@onready var flick_sound: AudioStreamPlayer = $FlickSound
@onready var whoosh_sound: AudioStreamPlayer = $WhooshSound
@onready var boing: AudioStreamPlayer = $Boing
@onready var stab_sound: AudioStreamPlayer = $StabSound

var inputs: PackedInt32Array = []

## Flicks a food item, to be stabbed after 2 beats
func flick_food(tick: int, type: FoodType):
	
	flick_sound.play()
	inputs.append(tick + 96)


func _process(_delta: float) -> void:
	
	for tick in inputs:
		
		if root.metronome.tick > tick + root.leniency:
			print("Missed")
			inputs.erase(tick)
	
	if Input.is_action_just_pressed("a"):
		
		for tick in inputs:
			var diff = root.metronome.tick - tick
			if abs(diff) <= root.leniency:
				inputs.erase(tick)
				stab_sound.play()
			elif abs(diff) <= root.barely:
				inputs.erase(tick)
				boing.play()
				print("Slip ", sign(diff))
			
			print(diff)
		
		whoosh_sound.play()
