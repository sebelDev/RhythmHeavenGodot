## Abstract base class for HUD scenes.
class_name BaseHUD extends SubViewportContainer

@onready var viewport: SubViewport = $Viewport

## Called when a perfect run is started.
func start_perfect() -> void:
	print("Go for a Perfect!")


## Called when a perfect run is broken.
func on_perfect_loss() -> void:
	print("Ack")


## Called when an accurate input is made.
func on_accurate_input(result: int, tick: int) -> void:
	print("Accurate input")


func end_perfect() -> void:
	print("Perfect ended")
