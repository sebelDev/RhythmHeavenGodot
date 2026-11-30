class_name RvlTapTroupe extends GameEngine

## tap.tres:
## animations
## 3: Tapper beat
##
## 4: Lift right leg
## 5: Tap left leg, lift right leg
## 6: Tap right leg, lift left leg
## 7: Tap right leg, lift right leg
##
## 8: Switch from regular rhythm to triple tap rhythm: Tap right, lift right
## 9: Triple tap rhythm, rhythm, tap left, lift right
## 10: Triple tap, tap right, lift right
##
## 11: Switch from regular rhythm to alternate rhythm: Tap left, lift right
## 12: Alternate rhythm, tap left, lift right
##
## 13: Lower right leg
## 14: Raise left lag
## 15: 

# rcad_tap_labels.h
# Animation names for the file "tap.tres"
#define tap_spot	0	// �Q�l�v���C�\���p�[�g�̃X�|�b�g
#define tap_foot_offset	1	// ���I�t�Z�b�g(���������S�ɂȂ�悤�ɍ��W�����炵�Ă܂�)
#define tap_Default	2	// �������
#define tap_Beat	3	// �r�[�g
#define tap_L_Up	4	// �ŏ��̈���ڂ̏���
#define tap_L_UpWithHitR	5	// �S��(�����ύX)
#define tap_L_UpWithHitL	6	// �S��(�����C��/���_���͗p)
#define tap_L_UpWithHitL2	7	// �S��(�t�_�W������̖߂莞)
#define tap_L_BackWithHitL	8	// �S��(�t�_�W�����O)
#define tap_L_BackWithHitR	9	// �t�_�W��(�t�B�j�b�V���J�n)
#define tap_L_BackToeKick	10	// �t�_�W��(�t�B�j�b�V��or���_���͗p)
#define tap_L_PullStartWithHitR	11	// �t�_�W��(�����)
#define tap_L_PullWithHitR	12	// �t�_�W��(�����ύX)
#define tap_L_Down	13	// �{�ԍŌ�̉��o�p
#define tap_R_Up	14	// (null)
#define tap_R_UpWithHitL	15	// (null)
#define tap_R_UpWithHitR	16	// (null)
#define tap_R_UpWithHitR2	17	// (null)
#define tap_R_BackWithHitR	18	// (null)
#define tap_R_BackWithHitL	19	// (null)
#define tap_R_BackToeKick	20	// (null)
#define tap_R_PullStartWithHitL	21	// (null)
#define tap_R_PullWithHitL	22	// (null)
#define tap_R_Down	23	// (null)
#define tap_frame_top	24	// ��t���[��
#define tap_frame_bottom	25	// ���t���[��
#define tap_Body	26	// (null)
#define tap_Body_Far	27	// (null)
#define tap_TestBeat	28	// (null)
#define tap_TestStepM	29	// (null)
#define tap_TestScoreM	30	// (null)
#define tap_TestStepS	31	// (null)
#define tap_TestStepS2	32	// (null)
#define tap_TestScoreS	33	// (null)
#define tap_TestStepL	34	// (null)
#define tap_TestScoreL	35	// (null)

@onready var tappers: Array[BXCADRenderer] = [$Visuals/Tapper0, $Visuals/Tapper1, $Visuals/Tapper2, $Visuals/Tapper3]
@onready var tapper_bodies: Array[Node2D] = [$Visuals/TapperBody0, $Visuals/TapperBody1, $Visuals/TapperBody2, $Visuals/TapperBody3]
@onready var side_eye_timer: Timer = $SideEyeTimer

## Steps.
var next_step: int = -1

var polymeter_start: int = -1
var polymeter_end: int = -1
var is_polymeter := false

var steps: int = 0
var polymeter_steps: int = 0

var _tapper_tweens: Dictionary[BXCADRenderer, Tween]

var _last_animation: int = 6

## Animation tracker for unnecessary player inputs
var opposite: bool = false

## "Ready!" cue. Each tap during this rhythm is exactly two-thirds of a beat apart, with the last one rounding to the nearest beat.
func c_switch_rhythm(current_tick: int, taps: int = 3) -> void:
	
	$Sounds/VoiceReady0.play()
	root.metronome.schedule_callable(current_tick + 48, $Sounds/VoiceReady1.play)
	root.metronome.schedule_callable(current_tick + 96, $Sounds/VoiceAnd.play)
	
	polymeter_start = current_tick + 48
	polymeter_end = polymeter_start + 48 + (taps - 1)*32
	
	print("Ready! ", polymeter_start, "-", polymeter_end)


## Makes all tappers besides the player's play a certain animation
func other_tappers_play_animation(i: int, duration: float) -> void:
	
	for t in tappers:
		if "3" in t.name:
			continue
		t.play_animation(i, duration)


## Makes a tapper's body bob down up
func tapper_body_bob(b: Node2D) -> void:
	
	var t = _tapper_tweens.get(b) as Tween
	if t != null:
		t.stop()
	
	b.position.y = 459.0 + 6.5
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_SINE)
	tween.tween_property(b, "position:y", 459.0, root.metronome.get_spb() * 0.25)
	tween.play()
	_tapper_tweens.set(b, tween)


## Plays beat animation for all tappers, including the player
func tappers_beat() -> void:
	
	for t in tapper_bodies:
		tapper_body_bob(t)
	
	other_tappers_play_animation(3, root.metronome.get_spb() * 8)
	$Visuals/Tapper3.play_animation(3, root.metronome.get_spb() * 8)


## Changes the facial expressions of the other tappers
func set_other_tapper_faces(frame: float) -> void:
	
	$Visuals/TapperBody0/Head.frame = frame
	$Visuals/TapperBody1/Head.frame = frame
	$Visuals/TapperBody2/Head.frame = frame


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	_last_animation = cue.metadata.get("animation")
	$Visuals/Tapper3.play_animation(cue.metadata.get("animation"), root.metronome.get_spb())
	
	if abs(result) < 3:
		
		root.input_tracker.accurate_input.emit(result, cue.tick)
		$Sounds/Step0.play()
		if cue.metadata.get("whip"):
			$Sounds/Whip.play()
		
	else:
		
		if side_eye_timer.time_left <= 0.0:
			set_other_tapper_faces(3)
		
		root.input_tracker.perfect_loss.emit()
		side_eye_timer.start()
		$Sounds/Outofsync.play()


func on_miss(cue: InputTracker.Cue = null) -> void:
	
	root.input_tracker.perfect_loss.emit()
	
	if cue != null:
		_last_animation = cue.metadata.get("animation")
		print("Missed.")
	
	if side_eye_timer.time_left <= 0.0:
		$Sounds/Mock.play()
		set_other_tapper_faces(2)
	
	side_eye_timer.start()


func create_input(tick: int, animation: int, whip: bool = false) -> void:
	
	for b in tapper_bodies:
		if "3" in b.name:
			continue
		root.metronome.schedule_callable(tick, tapper_body_bob, [b])
	
	root.metronome.schedule_callable(tick, other_tappers_play_animation, [animation, root.metronome.get_spb()])
	
	var cue = InputTracker.Cue.new(next_step, on_input, on_miss, self)
	cue.metadata = {"whip": whip, "animation": animation}
	root.input_tracker.cues.append(cue)


func single_step() -> void:
	
	if next_step == polymeter_start:
		# Ready! And.. (don't make an input yet)
		next_step += 48
		is_polymeter = true
		polymeter_steps = 0
		
	elif next_step > polymeter_start and next_step < polymeter_end:
		
		next_step += 32
		
		@warning_ignore("integer_division")
		var steps_until_end = (polymeter_end - next_step) / 32
		
		var anim: int
		
		if steps_until_end == 1:
			root.metronome.schedule_callable(next_step, $Sounds/VoiceTap0.play)
			
			if steps % 2 == 0:
				anim = 10
			else:
				anim = 20
			
		elif steps_until_end == 0:
			root.metronome.schedule_callable(next_step, $Sounds/VoiceTap1.play)
			
			if steps % 2 == 0:
				anim = 10
			else:
				anim = 20
			
		else:
			
			root.metronome.schedule_callable(next_step, get_node("Sounds/VoiceBom" + str(polymeter_steps % 2)).play)
			
			if steps_until_end == 2:
				if steps % 2 == 0:
					anim = 9
				else:
					anim = 19
				
				steps -= 1
			else:
				if polymeter_steps == 0:
					if steps % 2 == 0:
						anim = 11
					else:
						anim = 21
				else:
					if steps % 2 == 0:
						anim = 12
					else:
						anim = 22
			
			steps += 1
			polymeter_steps += 1
		
		create_input(next_step, anim)
		
	elif next_step == polymeter_end:
		
		# TAP!
		is_polymeter = false
		next_step += 32
		next_step = roundi(float(next_step) / 48.0) * 48
		root.metronome.schedule_callable(next_step, $Sounds/VoiceTap2.play)
		
		var anim = 7
		if steps % 2 == 1:
			anim = 17
		
		steps += 1
		
		create_input(next_step, anim, true)
		
	else:
		# Regular rhythm. Tap every beat
		next_step += 48
		
		var anim = 6
		if steps % 2 == 1:
			anim = 16
		
		if next_step == polymeter_start:
			anim = 10
			if steps % 2 == 1:
				anim = 20
		
		create_input(next_step, anim)
		
		steps += 1


## Indefinitely creates inputs each "step"
func engine_process() -> void:
	
	side_eye_timer.wait_time = root.metronome.get_spb() * 2.0
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		
		single_step()


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("a"):
		
		var responses = root.input_tracker.process_button("a", self)
		tapper_body_bob($Visuals/TapperBody3)
		
		if responses.is_empty():
			
			on_miss()
			
			var anim = _last_animation
			
			if opposite:
				if anim > 13:
					anim -= 10
				else:
					anim += 10
			opposite = not opposite
			
			$Visuals/Tapper3.play_animation(anim, root.metronome.get_spb())
			$Sounds/Boing.play()
			print("Unnecessary tap.")


func _on_side_eye_timeout() -> void:
	
	set_other_tapper_faces(5)
