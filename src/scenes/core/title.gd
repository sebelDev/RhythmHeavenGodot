extends CanvasLayer

func _ready() -> void:
	
	$HSlider.value = AudioServer.get_bus_volume_linear(0)
	$ScrollContainer/VBoxContainer/DiscDog.grab_focus.call_deferred()
	
	var b = BreadFactory.new()
	'''
	var list = [
		"res://assets/sprites/games/rvl_monkeywatch/watch.brcad",
		"res://assets/sprites/games/rvl_monkeywatch/watch_bg_00.brcad",
		"res://assets/sprites/games/rvl_monkeywatch/watch_bg_01.brcad",
		"res://assets/sprites/games/rvl_monkeywatch/watch_bg_02.brcad",
		"res://assets/sprites/games/rvl_monkeywatch/watch_eighth.brcad",
		"res://assets/sprites/games/rvl_monkeywatch/watch_eighth_fog.brcad",
		"res://assets/sprites/games/rvl_monkeywatch/watch_fog.brcad"
	]
	
	for x in list:
		b.bxcad_to_resource(x)
	'''


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(0, value)
	$SoundTest.play()
