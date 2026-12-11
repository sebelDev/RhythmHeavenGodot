extends BaseHUD

@onready var perfect_animator: AnimationPlayer = $Viewport/PerfectAnimator

func start_perfect() -> void:
	
	$PerfectStart.play()
	
	perfect_animator.play("start")
	await perfect_animator.animation_finished
	
	if $Viewport/PerfectHeart.visible:
		perfect_animator.play("loop")


func on_perfect_loss() -> void:
	
	perfect_animator.play("fail", -1, 3.0)
	$PerfectFail.play()


func end_perfect() -> void:
	
	perfect_animator.play("start", -1, -1.0, true)
	$PerfectEnd.play()
