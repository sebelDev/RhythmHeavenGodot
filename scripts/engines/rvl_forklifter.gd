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

@onready var template_pea: BXCADRenderer = $Visuals/TemplatePea

@onready var visuals: Node2D = $Visuals

var inputs: PackedInt32Array = []

## Flicks a food item, to be stabbed after 2 beats
func flick_food(tick: int, type: FoodType):
	
	hand_animator.stop()
	hand_animator.play("flick%s" % type)
	
	flick_sound.play()
	inputs.append(tick + 96)
	
	var pea = template_pea.duplicate(DUPLICATE_SCRIPTS)
	
	pea.ready.connect(func():
		pea.visible = true
		var animation_player = pea.get_node("Fly")
		var custom_speed = 1 / (root.metronome.get_spb() * 2)
		
		animation_player.play("Fly", 0, custom_speed)
		
		# Delete when the animation is finished
		animation_player.animation_finished.connect(func(anim_name):
			pea.queue_free()
		)
	)
	
	visuals.add_child(pea)


## Readies the finger with a specified food.
func ready_finger(type: FoodType):
	
	hand_animator.stop()
	hand_animator.play("ready%s" % type)


## Food currently on the fork is eaten. 
## If any of the food is a burger part, the special burger-eating sound effect will be used.
func eat_food() -> void:
	
	fork_animator.stop()
	var custom_speed = 1 / (root.metronome.get_spb() * 1)
	fork_animator.play("eat", 0, custom_speed)


func _process(_delta: float) -> void:
	
	for tick in inputs:
		
		if root.metronome.tick > tick + AccuracyManager.leniency:
			print("Missed")
			inputs.erase(tick)
			AccuracyManager.perfect_loss.emit()
	
	if Input.is_action_just_pressed("a"):
		
		fork_animator.stop()
		fork_animator.play("fork")
		
		var ghost = true
		
		for tick in inputs:
			
			var result: int = AccuracyManager.get_input_result(root.metronome.tick, tick)
			
			if result == AccuracyManager.GHOST_INPUT: continue
			
			if abs(result) <= 3:
				ghost = false
				inputs.erase(tick)
				
				if abs(result) < 3:
					stab_sound.play()
					AccuracyManager.accurate_input.emit()
				else:
					boing.play()
					AccuracyManager.perfect_loss.emit()
		
		if ghost:
			smack_sound.play()
		
		whoosh_sound.play()
