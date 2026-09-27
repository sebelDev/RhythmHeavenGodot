extends Node

@export var target: Node

func polish_control(node: Node) -> void:
	
	if node is Control:
		if node is Button:
			node.focus_entered.connect($MenuCursor.play)
	
	for child in node.get_children():
		
		if child is Control:
			polish_control(child)


func _ready() -> void:
	
	if target == null:
		printerr("No target set for UI polish")
		return
	
	polish_control(target)
