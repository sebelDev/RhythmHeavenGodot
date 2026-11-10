class_name RvlScrewbotFactory extends GameEngine

@onready var claw_arm: BXCADRenderer = $Visuals/Claw/Arm

func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("a"):
		$Sounds/Clank.play()
		claw_arm.play_animation(12, root.metronome.get_spb() * 4.0)
	
	if controller.is_action_just_pressed("b"):
		$Sounds/Clonk.play()
		claw_arm.play_animation(13, root.metronome.get_spb() * 4.0)
