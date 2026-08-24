extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	$ScrollContainer/VBoxContainer/Button.grab_focus.call_deferred()
