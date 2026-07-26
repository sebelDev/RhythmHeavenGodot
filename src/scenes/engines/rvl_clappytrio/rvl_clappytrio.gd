extends GameEngine

@export var clappers: Array[Node2D] = []

@onready var boing: AudioStreamPlayer = $Sounds/Boing

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("a"):
		
		clappers[2].animator.stop()
		clappers[2].animator.play("ghostclap")
		boing.play()
