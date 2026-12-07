extends CanvasLayer

func _ready() -> void:
	
	$HSlider.value = AudioServer.get_bus_volume_linear(0)
	$ScrollContainer/VBoxContainer/DiscDog.grab_focus.call_deferred()
	
	'''
	var b = BreadFactory.new()
	var list = [
		"res://assets/sprites/games/rvl_builttoscale/assembly.brcad",
		"res://assets/sprites/games/rvl_builttoscale/assembly_bg.brcad",
		"res://assets/sprites/games/rvl_builttoscale/assembly_com.brcad",
		"res://assets/sprites/games/rvl_builttoscale/assembly_parts.brcad",
	]
	
	for x in list:
		b.bxcad_to_resource(x)
	'''


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(0, value)
	$SoundTest.play()
