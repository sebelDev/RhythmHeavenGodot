extends Node

@export var target: Node

func polish_control(node: Node) -> void:
	
	if node is Control:
		if node is Button:
			node.focus_entered.connect($MenuCursor.play)
			node.mouse_entered.connect($MenuCursor.play)
		elif node is HSlider:
			node.value_changed.connect($Click.play)
	
	for child in node.get_children():
		
		if child is Control:
			polish_control(child)


# Wait a bit before adding sounds..
func _on_debounce_timeout() -> void:
	if target == null:
		printerr("No target set for UI polish")
		return
	
	polish_control(target)
