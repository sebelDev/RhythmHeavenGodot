extends CanvasLayer

func _ready() -> void:
	
	$HSlider.value = AudioServer.get_bus_volume_linear(0)
	
	$VBoxContainer/DiscDog.grab_focus.call_deferred()
	
	'''
	var b = BreadFactory.new()
	b.bxcad_to_resource("res://assets/sprites/rvl_doubledate/w_date.brcad", "res://assets/sprites/rvl_doubledate/w_date.tres")
	b.bxcad_to_resource("res://assets/sprites/rvl_doubledate/w_date_bg.brcad", "res://assets/sprites/rvl_doubledate/w_date_bg.tres")
	b.bxcad_to_resource("res://assets/sprites/rvl_doubledate/w_date_sport.brcad", "res://assets/sprites/rvl_doubledate/w_date_sport.tres")
	b.bxcad_to_resource("res://assets/sprites/rvl_doubledate/w_date_weasel.brcad", "res://assets/sprites/rvl_doubledate/w_date_weasel.tres")
	'''


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(0, value)
	$SoundTest.play()
