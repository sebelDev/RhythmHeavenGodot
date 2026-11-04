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

var next_step: int = -1

var polymeter_start: int = -1
var polymeter_end: int = -1
var is_polymeter := false
var steps: int = 0

func switch_rhythm(current_tick: int, taps: int = 3) -> void:
	
	$Sounds/VoiceReady0.play()
	root.metronome.schedule_callable(current_tick + 48, $Sounds/VoiceReady1.play)
	root.metronome.schedule_callable(current_tick + 96, $Sounds/VoiceAnd.play)
	
	polymeter_start = current_tick + 48
	polymeter_end = polymeter_start + 48 + (taps - 1)*32
	
	print("Ready!", polymeter_start, "-", polymeter_end)


func other_tappers_play_animation(i: int, duration: float) -> void:
	
	for t in tappers:
		t.play_animation(i, duration)
		
		if t == $Visuals/Tapper3:
			continue


func tappers_beat() -> void:
	
	other_tappers_play_animation(3, root.metronome.get_spb() * 0.5)
	$Visuals/Tapper3.play_animation(3, root.metronome.get_spb() * 0.5)


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		if cue.metadata.get("whip"):
			$Sounds/Whip.play()
		else:
			
			$Sounds/Step0.play()
			
		if cue.metadata.get("steps") % 1 == 0:
			$Visuals/Tapper3.play_animation(5, root.metronome.get_spb())
		else:
			$Visuals/Tapper3.play_animation(15, root.metronome.get_spb())
		
	else:
		$Sounds/Outofsync.play()


func on_miss(cue: InputTracker.Cue) -> void:
	
	print("Missed.")


## Indefinitely creates inputs each "step"
func engine_process() -> void:
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		
		var metadata: Variant = {"steps": steps}
		
		if next_step == polymeter_start:
			# Ready! And.. (don't make an input yet)
			steps = 0
			next_step += 48
			is_polymeter = true
			root.metronome.schedule_callable(next_step, $Visuals/Tapper0.play_animation, [12, 0.2])
			
			return
			
		elif next_step > polymeter_start and next_step < polymeter_end:
			# bom bom..
			next_step += 32
			
			var steps_until_end = (polymeter_end - next_step) / 32
			
			if steps_until_end == 1:
				root.metronome.schedule_callable(next_step, $Sounds/VoiceTap0.play)
			elif steps_until_end == 0:
				root.metronome.schedule_callable(next_step, $Sounds/VoiceTap1.play)
			else:
				root.metronome.schedule_callable(next_step, get_node("Sounds/VoiceBom" + str(steps % 2)).play)
				steps += 1
			
			root.metronome.schedule_callable(next_step, $Visuals/Tapper0.play_animation, [6, 0.2])
		elif next_step == polymeter_end:
			# TAP!
			is_polymeter = false
			metadata.set("whip", true)
			next_step += 32
			next_step = roundi(float(next_step) / 48.0) * 48
			root.metronome.schedule_callable(next_step, $Sounds/VoiceTap2.play)
			root.metronome.schedule_callable(next_step, $Visuals/Tapper0.play_animation, [5, 0.2])
		else:
			# Regular rhythm. Tap every beat
			next_step += 48
			
			if steps % 1 == 0:
				root.metronome.schedule_callable(next_step, other_tappers_play_animation, [5, 0.2])
			else:
				root.metronome.schedule_callable(next_step, other_tappers_play_animation, [15, 0.2])
			
			steps += 1
		
		#root.metronome.schedule_callable(next_step, $Sounds/Step1.play)
		var cue = InputTracker.Cue.new(next_step, on_input, on_miss, self)
		cue.metadata = metadata
		root.input_tracker.cues.append(cue)


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("a"):
		
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			$Sounds/Boing.play()
			#print(root.metronome.tick)
