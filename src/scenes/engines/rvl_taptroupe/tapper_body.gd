@tool extends Node2D

@export var bxcad: BXCAD:
	set(value):
		bxcad = value
		
		body.bxcad = value
		bow.bxcad = value
		head.bxcad = value

@onready var body: BXCADRenderer = $Body
@onready var bow: BXCADRenderer = $Bow
@onready var head: BXCADRenderer = $Head

@onready var base_position := global_position

var current_tween: Tween = null

func step(duration: float) -> void:
	
	if current_tween != null:
		if current_tween.is_running():
			current_tween.stop()
		current_tween = null
	
	global_position = base_position + Vector2(0, 32)
	current_tween = Tween.new()
	current_tween.set_ease(Tween.EASE_OUT)
	current_tween.set_trans(Tween.TRANS_SINE)
	current_tween.tween_property(self, "global_position", base_position, duration)
	current_tween.play()
