extends CanvasLayer

func _ready() -> void:
	
	$HSlider.value = AudioServer.get_bus_volume_linear(0)
	
	$VBoxContainer/DiscDog.grab_focus.call_deferred()
	
	'''
	var b = BreadFactory.new()
	b.bxcad_to_resource("res://assets/sprites/games/rvl_taptroupe/tap.brcad", "res://assets/sprites/games/rvl_taptroupe/tap.tres")
	b.bxcad_to_resource("res://assets/sprites/games/rvl_taptroupe/tap_bg.brcad", "res://assets/sprites/games/rvl_taptroupe/tap_bg.tres")
	b.bxcad_to_resource("res://assets/sprites/games/rvl_taptroupe/tapman.brcad", "res://assets/sprites/games/rvl_taptroupe/tapman.tres")
	'''


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(0, value)
	$SoundTest.play()
