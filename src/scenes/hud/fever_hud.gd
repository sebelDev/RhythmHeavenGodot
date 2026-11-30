extends BaseHUD

var showing_perfect := false

@onready var go_for_perfect: BXCADRenderer = $Viewport/PerfectDisplay/GoForPerfect
@onready var perfect_p: BXCADRenderer = $Viewport/PerfectDisplay/P
@onready var perfect_display: Node2D = $Viewport/PerfectDisplay

func _on_perfect_blink_timeout() -> void:
	
	if not showing_perfect:
		return
	
	go_for_perfect.play_animation(30, 1.0)


func start_perfect() -> void:
	
	showing_perfect = true
	perfect_display.visible = true


func on_accurate_input(result: int, tick: int) -> void:
	
	if not showing_perfect:
		return
	
	perfect_p.play_animation(28, 0.5)


func on_perfect_loss() -> void:
	
	showing_perfect = false
	$PerfectLoss.play()
	
	perfect_p.play_animation(29, 1.0)
	go_for_perfect.visible = false
	
	await perfect_p.animation_complete
	
	perfect_display.visible = false
