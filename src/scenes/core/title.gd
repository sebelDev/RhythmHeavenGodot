extends CanvasLayer

func _ready() -> void:
	
	$ScrollContainer/VBoxContainer/DiscDog.grab_focus.call_deferred()
	
	@warning_ignore("standalone_expression")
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


func _on_settings_pressed() -> void:
	
	Settings.show_menu()
