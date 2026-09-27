extends CanvasLayer

var game_to_load: GameMetadata

@onready var overlay: ColorRect = $Overlay

func cut_to_rhythm_game(meta: GameMetadata) -> void:
	
	$PlayBegin.play()
	
	await fade_overlay(1.0, 0.2)
	
	get_tree().paused = false
	Global.game_to_load = meta
	get_tree().change_scene_to_file("res://src/scenes/core/game.tscn")
	
	await get_tree().create_timer(0.5).timeout
	
	await fade_overlay(0.0, 0.2)


func cut_to_title() -> void:
	
	await fade_overlay(1.0, 0.2)
	
	get_tree().paused = false
	get_tree().change_scene_to_file("res://src/scenes/core/title.tscn")
	
	await get_tree().create_timer(0.5).timeout
	
	await fade_overlay(0.0, 0.2)


func fade_overlay(opacity: float, duration: float) -> void:
	
	var tween = create_tween()
	tween.tween_property(overlay, "modulate:a", opacity, duration)
	tween.play()
	await tween.finished
