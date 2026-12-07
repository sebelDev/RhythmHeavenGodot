class_name RvlBuiltToScale extends GameEngine

@onready var path_0: Path2D = $Visuals/Path0
@onready var path_1: Path2D = $Visuals/Path1
@onready var path_2: Path2D = $Visuals/Path2

class Rod extends RefCounted:
	
	var engine: RvlBuiltToScale
	var i: int = 0
	var dir: int = 1
	var next_step: int = -1
	
	var last_dir: int = 1
	
	var path_follow: PathFollow2D
	var sprite: BXCADRenderer
	
	func bounce(slip: bool = false) -> void:
		
		next_step += 48
		
		if not slip:
			engine.bounce_spring(i)
		else:
			engine.get_node("Sounds/BounceSlip").play()
		
		
		last_dir = dir
		reparent_path_follow()
		i += dir
		if i == 0 or i == 3:
			dir *= -1
		
		if i == 2:
			engine.create_bounce_input(next_step, self)
	
	
	func reposition_path_follow() -> void:
		
		var e = (next_step - engine.root.metronome.tick) / 48
		
		if last_dir == 1:
			path_follow.progress_ratio = 1.0 - e
		else:
			path_follow.progress_ratio = e
	
	
	func reparent_path_follow() -> void:
		
		var next = i + dir
		if (i == 0 and next == 1) or (next == 0 and i == 1):
			path_follow.reparent(engine.path_0)
		elif (i == 1 and next == 2) or (next == 1 and i == 2):
			path_follow.reparent(engine.path_1)
		elif (i == 2 and next == 3) or (i == 3 and next == 2):
			path_follow.reparent(engine.path_2)
		
		if dir == 1:
			path_follow.progress_ratio = 0.0
		else:
			path_follow.progress_ratio = 1.0


var rods: Array[Rod] = []

func engine_process() -> void:
	
	$Sounds/Prepare.pitch_scale = root.metronome.get_bpm() / 98.0
	
	for r in rods:
		
		r.reposition_path_follow()
		
		if root.metronome.tick < r.next_step:
			continue
		
		if r.i != 2:
			r.bounce()


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("a"):
		
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			# AB inputs
			print("unnecessary bounce")


func create_bounce_input(tick: int, rod: Rod) -> void:
	
	var cue = InputTracker.Cue.new(tick, on_bounce_input, on_bounce_miss, self)
	cue.metadata = {"rod": rod}
	cue.label = "Bounce"
	root.input_tracker.cues.append(cue)


func on_bounce_input(cue: InputTracker.Cue, result: int) -> void:
	
	var metadata = cue.metadata as Dictionary
	
	var slip = abs(result) > 2
	metadata["rod"].bounce(slip)
	
	if not slip:
		root.input_tracker.accurate_input.emit(result, cue.tick)
	else:
		root.input_tracker.perfect_loss.emit()


func on_bounce_miss(cue: InputTracker.Cue) -> void:
	
	root.input_tracker.perfect_loss.emit()


func bounce_spring(i: int) -> void:
	
	get_node("Sounds/Bounce" + str(i)).play()
	
	get_node("Visuals/Spring" + str(i)).play_animation(6, root.metronome.get_spb())
	get_node("Visuals/Spring" + str(i) + "/UnkAttach/Box").play_animation(1, root.metronome.get_spb() * 0.25)


func c_spawn_rod(current_tick: int, from_right: bool = false) -> void:
	
	var r = Rod.new()
	
	r.engine = self
	r.next_step = current_tick + 48
	
	r.path_follow = $Visuals/RodTemplate.duplicate()
	r.path_follow.visible = true
	add_child(r.path_follow)
	
	if from_right:
		r.i = 3
		r.dir = -1
	else:
		r.i = 0
		r.dir = 1
	
	r.reparent_path_follow()
	rods.append(r)
