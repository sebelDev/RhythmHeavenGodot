## Base class for all game engines.
class_name GameEngine extends CanvasLayer

@export var screen_size: Vector2 = Vector2(1920, 1080)

@export var can_handle_inputs := true

var root: GameRoot

@onready var controller: Controller = $Controller


func change_sound_bus(node: Node, bus: StringName) -> void:
	
	if node is AudioStreamPlayer:
		node.bus = bus
	
	for c in node.get_children():
		change_sound_bus(c, bus)


func engine_handle_inputs() -> void:
	
	pass


func engine_process() -> void:
	
	pass


func _process(delta: float) -> void:
	
	engine_handle_inputs()
	engine_process()
