extends GameEngine

@onready var sfx_bite_free: AudioStreamPlayer = $Sounds/BiteFree

func engine_handle_inputs() -> void:
	
	if root.controller.is_action_just_pressed("a"):
		
		sfx_bite_free.play()
