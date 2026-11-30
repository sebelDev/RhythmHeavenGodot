extends BaseHUD

@onready var plabel: Label = $Viewport/Label

func start_perfect() -> void:
	
	plabel.visible = true
	$PerfectStart.play()


func on_perfect_loss() -> void:
	
	plabel.visible = false
	$PerfectFail.play()


func end_perfect() -> void:
	
	plabel.visible = false
	$PerfectEnd.play()
