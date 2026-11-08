## Base class for all game engines. Game engines handle cues, visuals and sound effects for one particular game.[br]
## All cue functions should start with [code]c_[/code].
class_name GameEngine extends CanvasLayer

## What size the viewport containing this game engine should be set to
@export var screen_size: Vector2 = Vector2(1920, 1080)

@export var is_practice: bool = false

var root: GameRoot

## Node that detects inputs
@onready var controller: Controller = $Controller

## Changes the [member AudioStreamPlayer.bus] property of all [AudioStreamPlayer] descendants of [param node]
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
