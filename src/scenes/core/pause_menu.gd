extends CanvasLayer

signal unpause

@onready var buttons: Array[Button] = [
	$ColorRect/VBoxContainer/Resume,
	$ColorRect/VBoxContainer/Restart,
	$ColorRect/VBoxContainer/Quit
]

func _on_visibility_changed() -> void:
	
	if visible:
		$ColorRect/VBoxContainer/Resume.grab_focus.call_deferred()


func _on_resume_pressed() -> void:
	unpause.emit()


func _on_restart_pressed() -> void:
	
	for b in buttons:
		b.disabled = true
	
	Global.load_game()


func _on_quit_pressed() -> void:
	
	# Title
	get_tree().change_scene_to_file("uid://dpdhgjmfwu5eq")
