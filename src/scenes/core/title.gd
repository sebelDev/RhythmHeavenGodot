extends CanvasLayer

func _ready() -> void:
	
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
