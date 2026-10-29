extends CanvasLayer

func _ready() -> void:
	
	$HSlider.value = AudioServer.get_bus_volume_linear(0)
	$ScrollContainer/VBoxContainer/DiscDog.grab_focus.call_deferred()
	
	var b = BreadFactory.new()
	#b.bxcad_to_resource("res://assets/sprites/games/rvl_flockstep/birds_i.brcad")
	#b.bxcad_to_resource("res://assets/sprites/games/rvl_flockstep/birds_bg.brcad")
	#b.bxcad_to_resource("res://assets/sprites/games/rvl_flockstep/birds_stage_effect_00.brcad")
	#b.bxcad_to_resource("res://assets/sprites/games/rvl_flockstep/birds_stage_effect_02.brcad")
	#b.bxcad_to_resource("res://assets/sprites/games/rvl_flockstep/birds_stage_effect_01.brcad")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(0, value)
	$SoundTest.play()
