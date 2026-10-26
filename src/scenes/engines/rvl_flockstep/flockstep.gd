class_name RvlFlockStep extends GameEngine

const _STEP_LENGTH: float = 12.0

## rcad_birds_i_labels.h
#define birds_i_R_beat	0	// (null)
#define birds_i_R_walk_00	1	// �E���グ��
#define birds_i_R_walk_01	2	// �������݂���
#define birds_i_R_squat	3	// ���Ⴊ��
#define birds_i_R_jump	4	// �W�����v
#define birds_i_R_jump_miss	5	// �W�����v�Ǔ�
#define birds_i_L_beat	6	// (null)
#define birds_i_L_walk_00	7	// �����グ��
#define birds_i_L_walk_01	8	// �E�����݂���
#define birds_i_L_squat	9	// ���Ⴊ��
#define birds_i_L_jump	10	// �W�����v
#define birds_i_L_jump_miss	11	// �W�����v�Ǔ�
#define birds_i_miss_back	12	// �Ǔ˂��ꂽ�Ƃ��̓���
#define birds_i_miss_front	13	// �Ǔ˂����Ƃ��̓���
#define birds_i_muka	14	// �{��}�[�N�i�q���ŕ\���j
#define birds_i_miss_squat	15	// ���Ⴊ�݃~�X
#define birds_i_fly	16	// ���n
#define birds_i_fly_loop	17	// ���n
#define birds_i_land	18	// ���n
#define birds_i__miss_back	19	// �Ǔ˂��ꂽ�Ƃ��̓���
#define birds_i__miss_front	20	// �Ǔ˂����Ƃ��̓���

var next_step: int = -1
var step_i: int = 0

var player_foot_down := false
var player_step_i: int = 0

@export var auto_birds: Array[BXCADRenderer]

@onready var player_bird: BXCADRenderer = $Visuals/Bird2
@onready var camera: Camera2D = $Visuals/Camera


func on_step_input(cue: InputTracker.Cue, result: int) -> void:
	
	player_bird.position.x -= _STEP_LENGTH
	
	if abs(result) < 3:
		$Sounds/Step.play()
		
		if player_step_i % 2 == 0:
			player_bird.play_animation(2, 0.45)
		else:
			player_bird.play_animation(8, 0.45)
		
		player_foot_down = true
		player_step_i += 1
		
	else:
		print('*BOING*')
		$Sounds/Boing.play()
		root.input_tracker.perfect_loss.emit()
		player_foot_down = false
		
		if result < 0:
			player_bird.play_animation(19, 0.6)
		else:
			player_bird.play_animation(20, 0.6)


func on_step_miss(cue: InputTracker.Cue) -> void:
	
	player_bird.play_animation(19, 0.6)
	print("Keep moving buddy!")
	root.input_tracker.perfect_loss.emit()
	$Sounds/CartoonStump0.play()
	
	player_bird.position.x -= _STEP_LENGTH
	player_foot_down = false


## A step for adding inputs. Not to be confused with the thing the birds do when walking.
func single_step() -> void:
	
	flock_step(next_step, step_i)
	
	next_step += 48
	
	var cue = InputTracker.Cue.new(next_step, on_step_input, on_step_miss, self)
	root.input_tracker.cues.append(cue)
	
	step_i += 1


## Plays animation for the whole flock doing a step after one beat
func flock_step(tick: int, i: int) -> void:
	
	root.metronome.schedule_callable(tick + 48, camera.set, ["position", camera.position + Vector2.LEFT * _STEP_LENGTH])
	
	for bird in auto_birds:
		var step_tick = tick + 48 + randi_range(-2, 2)
		root.metronome.schedule_callable(step_tick, single_bird_step, [bird, step_tick, i])


func single_bird_step(bird: BXCADRenderer, tick: int, i: int) -> void:
	
	var anim_0 = 2
	
	if i % 2 == 1:
		anim_0 = 8
	
	bird.position.x -= _STEP_LENGTH
	bird.play_animation(anim_0, 0.45)
	root.metronome.schedule_callable(tick + 24, bird.play_animation, [anim_0 - 1, 0.45])


func engine_process() -> void:
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		
		single_step()


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("a"):
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			print("Hey, watch it!")
			$Sounds/CartoonStump0.play()
			player_bird.play_animation(20, 0.6)
			root.input_tracker.perfect_loss.emit()
	
	if player_foot_down and not controller.is_action_pressed("a"):
		player_foot_down = false
		$Sounds/StepRelease.play()
		
		if player_step_i % 1 == 0:
			player_bird.play_animation(1, 0.45)
		else:
			player_bird.play_animation(8, 0.45)
