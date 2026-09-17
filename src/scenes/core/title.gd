extends CanvasLayer

const FEEDINGTHEBEAST = preload("uid://bb2m2ktcv7lc5")
const DISCDOG = preload("uid://iqdrm80wvjmt")
const NTR_FILLBOTS = preload("uid://cbvgjxqk6va73")
const HOOPTRUNDLING = preload("uid://datw0dbqxfshq")


func _on_button_pressed() -> void:
	
	Global.game_to_load = DISCDOG
	await get_tree().change_scene_to_file("res://src/scenes/core/instance.tscn")


func _on_feeding_the_beast_pressed() -> void:
	
	Global.game_to_load = FEEDINGTHEBEAST
	await get_tree().change_scene_to_file("res://src/scenes/core/instance.tscn")


func _on_fillbots_pressed() -> void:
	
	Global.game_to_load = NTR_FILLBOTS
	await get_tree().change_scene_to_file("res://src/scenes/core/instance.tscn")


func _on_hoop_trundling_pressed() -> void:
	Global.game_to_load = HOOPTRUNDLING
	await get_tree().change_scene_to_file("res://src/scenes/core/instance.tscn")
