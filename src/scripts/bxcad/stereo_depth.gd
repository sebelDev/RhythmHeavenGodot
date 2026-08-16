## I honestly don't care about whatever this is. Is this for the 3D feature 3DS consoles had?
## Either way, I'm not using it so it doesn't matter
class_name StereoDepth extends Resource

@export var top_left: float
@export var top_right: float
@export var bottom_left: float
@export var bottom_right: float

func _init(t_top_left: float, t_top_right: float, b_bottom_left: float, b_bottom_right: float) -> void:
	top_left = t_top_left
	top_right = t_top_right
	bottom_left = b_bottom_left
	bottom_right = b_bottom_right
