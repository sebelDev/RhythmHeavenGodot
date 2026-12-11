class_name PauseMenu extends CanvasLayer

@export var can_pause := true

#var _current_tween: Tween

@onready var button_resume: Button = $Elements/Buttons/Resume
@onready var button_title: Button = $Elements/Buttons/Resume

@onready var cooldown: Timer = $Cooldown

func pause() -> void:
	
	if not can_pause:
		return
	
	if cooldown.time_left > 0.0:
		return
	
	cooldown.start()
	$PauseBegin.play()
	
	get_tree().paused = true
	visible = true
	button_resume.grab_focus.call_deferred()


func resume() -> void:
	
	if Settings.menu.visible:
		return
	
	$PauseEnd.play()
	cooldown.start()
	
	get_tree().paused = false
	visible = false
	button_resume.release_focus()


func _process(_delta: float) -> void:
	
	if Input.is_action_just_pressed("pause"):
		
		if not get_tree().paused:
			pause()
		else:
			resume()  


func _on_title_pressed() -> void:
	
	$PauseToMenu.play()
	
	button_resume.disabled = true
	button_title.disabled = true
	
	Global.cut_to_title()


func _on_settings_pressed() -> void:
	
	Settings.show_menu()
