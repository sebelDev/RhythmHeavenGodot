extends CanvasLayer

var game_to_load: GameMetadata
var game_result: GameResult

@onready var overlay: ColorRect = $Overlay

func cut_to_rhythm_game(meta: GameMetadata) -> void:
	
	$PlayBegin.play()
	
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	await fade_overlay(1.0, 0.2)
	
	get_tree().unload_current_scene()
	
	await get_tree().create_timer(0.5).timeout
	
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	Global.game_to_load = meta
	get_tree().change_scene_to_file("res://src/scenes/core/game.tscn")
	get_tree().paused = false
	
	await fade_overlay(0.0, 0.2)


func cut_to_title() -> void:
	
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	await fade_overlay(1.0, 0.2)
	
	get_tree().unload_current_scene()
	
	await get_tree().create_timer(0.5).timeout
	
	get_tree().change_scene_to_file("res://src/scenes/core/title.tscn")
	get_tree().paused = false
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	await fade_overlay(0.0, 0.2)


func fade_overlay(opacity: float, duration: float) -> void:
	
	var tween = create_tween()
	tween.tween_property(overlay, "modulate:a", opacity, duration)
	tween.play()
	await tween.finished
