class_name RvlBoardMeeting extends GameEngine

@export var pigs: Array[BXCADRenderer] = []

@onready var player_pig = pigs[-1]

@onready var secretary: BXCADRenderer = $Visuals/Secretary
@onready var secretary_face: BXCADRenderer = $Visuals/Secretary/HeadPivot/Head

var auto_beat := true

var spin_state: Dictionary[int, bool] = {}

var _next_step: int = -1

func beat_animation() -> void:
	
	secretary.play_animation(0, root.metronome.get_spb())
	
	for p in pigs:
		if not ((p.playing_animation and p.index != 1) or p.index in [2]):
			p.play_animation(1, root.metronome.get_spb())


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	var player_i = pigs.size() - 1
	if abs(result) < 3:
		
		root.input_tracker.accurate_input.emit(result, cue.tick)
		$Sounds/Chair.stop()
		if cue.metadata:
			$Sounds/StopAll.play()
			secretary_face.play_animation(6, root.metronome.get_spb())
		
		stop_pig(player_i, cue.metadata)
	else:
		
		on_miss(cue)


func on_miss(cue) -> void:
	
	var player_i = pigs.size() - 1
	
	$Sounds/Cough1.play()
	$Sounds/Chair.stop()
	root.input_tracker.perfect_loss.emit()
	
	if spin_state[player_i] == false:
		return
	
	if cue != null:
		secretary_face.play_animation(4, root.metronome.get_spb() * 2.0)
	
	spin_state[player_i] = false
	get_node("Sounds/Spin" + str(player_i)).stop()
	
	pigs[-1].play_animation(7, root.metronome.get_spb())


func _ready() -> void:
	
	root.metronome.beat_passed.connect(func():
		if auto_beat: beat_animation()
	)
	
	_next_step = root.metronome.tick
	var i = 0
	for p in pigs:
		spin_state[i] = false
		i += 1


func spin_pig(i: int) -> void:
	
	spin_state[i] = true
	get_node("Sounds/Spin" + str(i + 1)).play()
	pigs[i].play_animation(3, root.metronome.get_spb() * 0.5)


func stop_pig(i: int, muted := false) -> void:
	
	spin_state[i] = false
	get_node("Sounds/Spin" + str(i + 1)).stop()
	pigs[i].play_animation(5, root.metronome.get_spb())
	
	if not muted:
		get_node("Sounds/Stop" + str(i + 1)).play()


func c_prepare() -> void:
	
	$Sounds/StartPrepare.play()
	for p in pigs:
		p.play_animation(2, root.metronome.get_spb())


func c_start_spin(current_tick: int, interval: int = 48) -> void:
	
	var i = 0
	$Sounds/Chair.play()
	for p in pigs:
		root.metronome.schedule_callable(current_tick, spin_pig, [i])
		current_tick += interval
		i += 1


func c_all_spin() -> void:
	
	$Sounds/Chair.play()
	var i = 0
	for p in pigs:
		spin_pig(i)
		i += 1


func c_stop(current_tick: int, interval: int = 48) -> void:
	
	var i = 0
	for p in pigs:
		root.metronome.schedule_callable(current_tick, stop_pig, [i])
		current_tick += interval
		i += 1
		
		if i == pigs.size() - 1:
			break
	
	var cue = InputTracker.Cue.new(current_tick, on_input, on_miss, self)
	cue.label = "Stop"
	cue.metadata = false
	root.input_tracker.cues.append(cue)


func c_all_stop_onbeat(current_tick: int) -> void:
	
	secretary.play_animation(1, root.metronome.get_spb())
	$Sounds/One.play()
	root.metronome.schedule_callable(current_tick + root.metronome.swing, $Sounds/Two.play)
	root.metronome.schedule_callable(current_tick + 48, $Sounds/Three.play)
	
	var i = 0
	for p in pigs:
		root.metronome.schedule_callable(current_tick + 96, stop_pig, [i, true])
		i += 1
		if i == pigs.size() - 1:
			break
	
	var cue = InputTracker.Cue.new(current_tick+96, on_input, on_miss, self)
	cue.label = "Allstop"
	cue.metadata = true
	root.input_tracker.cues.append(cue)


func c_all_stop_offbeat(current_tick: int) -> void:
	
	
	root.metronome.schedule_callable(current_tick + root.metronome.swing, $Sounds/One.play)
	root.metronome.schedule_callable(current_tick + root.metronome.swing, func():
		secretary.play_animation(1, root.metronome.get_spb())
	)
	
	root.metronome.schedule_callable(current_tick + 48, $Sounds/Two.play)
	root.metronome.schedule_callable(current_tick + 48 + root.metronome.swing, $Sounds/Three.play)
	
	var i = 0
	for p in pigs:
		root.metronome.schedule_callable(current_tick + 96 + root.metronome.swing, stop_pig, [i, true])
		i += 1
		if i == pigs.size() - 1:
			break
	
	var cue = InputTracker.Cue.new(current_tick+96 + root.metronome.swing, on_input, on_miss, self)
	cue.label = "Allstop"
	cue.metadata = true
	root.input_tracker.cues.append(cue)


func engine_process() -> void:
	
	for p in pigs:
		p.get_node("HeadPivot/Head").visible = p.index in [0, 1]
	
	secretary_face.visible = secretary.index in [0, 1]
	
	# Looping spin animation
	if root.metronome.tick >= _next_step:
		_next_step += 24
		
		var i = 0
		for p in pigs:
			if spin_state.get(i) == true:
				p.play_animation(3, root.metronome.get_spb() * 0.5)
			i += 1


func engine_handle_inputs() -> void:
	
	if spin_state.get(pigs.size() - 1) == false:
		return
	
	if controller.is_action_just_pressed("a"):
		spin_state.set(pigs.size() - 1, false)
		
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			$Sounds/Cough0.play()
			pigs[-1].play_animation(7, root.metronome.get_spb())
			
			# Dizzy face
			pigs[-1].get_node("HeadPivot/Head").play_animation(10, root.metronome.get_spb() * 2.0)
			
			root.input_tracker.perfect_loss.emit()
			print("Unnecessary stop.")
