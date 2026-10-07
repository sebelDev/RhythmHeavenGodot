@tool 
extends Path2D

@onready var path_follow: PathFollow2D = $PathFollow

## 0.0 is start, 1.0 is when it should be kicked
@export var progress := 0.0:
	set(value):
		progress = value
		path_follow.progress_ratio = progress * 0.34
		path_follow.rotation_degrees = progress * 10.0
		
		if path_follow.progress_ratio >= 1.0 and not Engine.is_editor_hint():
			queue_free()


@export var tick: int = 0

@export var metronome: Metronome

func _process(delta: float) -> void:
	
	if Engine.is_editor_hint(): return
	progress = 1 - ((tick - metronome.tick) / 48)
