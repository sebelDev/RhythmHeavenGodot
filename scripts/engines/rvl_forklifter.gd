## Game engine of Fork Lifter (Wii)
class_name RvlForkLifter extends GameEngine

enum FoodType {PEA, BURGER_TOP, BURGER_MIDDLE, BURGER_BOTTOM}

@onready var flick_sound: AudioStreamPlayer = $FlickSound

## Flicks a food item, to be stabbed after 2 beats
func flick_food(tick: int, type: FoodType):
	
	flick_sound.play()
	print("Flicking food..!", tick)
