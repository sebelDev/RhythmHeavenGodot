class_name PauseMenu extends CanvasLayer

@export var can_pause := true

func pause() -> void:
	
	if not can_pause:
		return
	
	$PauseBegin.play()
	
	get_tree().paused = true
	visible = true
	$Buttons/Resume.grab_focus.call_deferred()


func resume() -> void:
	
	$PauseEnd.play()
	
	get_tree().paused = false
	visible = false
	$Buttons/Resume.release_focus()


func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("pause"):
		
		if not get_tree().paused:
			pause()
		else:
			resume()  


func _on_title_pressed() -> void:
	
	$PauseToMenu.play()
	
	$Buttons/Resume.disabled = true
	$Buttons/Title.disabled = true
	
	Global.cut_to_title()
