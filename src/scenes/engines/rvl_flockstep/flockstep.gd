## Flock Step from Rhythm Heaven Fever.[br]
## Similarly to Germ Aerobics, this engine works in steps to constantly add inputs, however there is no proper countin cue as Fever had none.[br]
## When charting in code, just set [member next_step] to the tick one beat before the first step input to start a flock walk.[br]
## There is also no ability to stop.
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

var _player_foot_down := false
var _player_step_i: int = 1

## Private variable. The last tick A was pressed.
var _a_last_press: float = -1

## Private variable. The last tick B was pressed.
var _b_last_press: float = -1

## Private variable. The last tick A was released.
var _a_last_release: float = -1

## Private variable. The last tick B was released.
var _b_last_release: float = -1

var squatting: bool = false
var squat_end: float = -1

var _step_was_unnecessary: bool = false

@export var auto_birds: Array[BXCADRenderer]

@onready var player_bird: BXCADRenderer = $Visuals/Bird2
@onready var camera: Camera2D = $Visuals/Camera

func on_step_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		$Sounds/Step.play()
		
		if _player_step_i % 2 == 0:
			player_bird.play_animation(2, 0.45)
		else:
			player_bird.play_animation(8, 0.45)
		
		_player_foot_down = true
		
	else:
		player_bird.position.x -= _STEP_LENGTH
		print('*BOING*')
		$Sounds/Boing.play()
		root.input_tracker.perfect_loss.emit()
		_player_foot_down = false
		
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
	
	if _player_foot_down:
		player_bird.position.x -= _STEP_LENGTH
		_player_foot_down = false


## All birds bob their legs.
func all_birds_beat() -> void:
	
	for b in auto_birds:
		b.play_animation(6, 0.5)
	
	if not player_bird.playing_animation:
		if _player_step_i % 1 == 0:
			player_bird.play_animation(6, 0.5)
		else:
			player_bird.play_animation(0, 0.5)


## All birds lift their legs in preparation to walk
func all_birds_lift_leg() -> void:
	
	for b in auto_birds:
		b.position.x -= _STEP_LENGTH
		b.play_animation(1, 0.45)
	
	player_bird.position.x -= _STEP_LENGTH
	if _player_step_i % 1 == 0:
		player_bird.play_animation(1, 0.45)
	else:
		player_bird.play_animation(8, 0.45)


## Starts a jump cue. A and B must be held together after 2 beats and released 1 beat after that.
func c_jump(current_tick: int) -> void:
	
	for i in 3:
		root.metronome.schedule_callable(current_tick + i*48, get_node("Sounds/JumpCue" + str(i)).play)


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
	
	bird.play_animation(anim_0, 0.45)
	root.metronome.schedule_callable(tick + 24, bird.play_animation, [anim_0 - 1, 0.45])
	root.metronome.schedule_callable(tick + 24, func():
		bird.position.x -= _STEP_LENGTH
	)


func engine_process() -> void:
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		
		single_step()


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("b"):
		_b_last_press = root.metronome.tick
	
	if controller.is_action_just_pressed("a"):
		
		_a_last_press = root.metronome.tick
		
		_player_step_i += 1
		var responses = root.input_tracker.process_button("a", self)
		
		_step_was_unnecessary = responses.is_empty()
	
	if controller.is_action_just_released("a"):
		
		_a_last_release = root.metronome.tick
		
		if _player_foot_down:
			_player_foot_down = false
			$Sounds/StepRelease.play()
			
			player_bird.position.x -= _STEP_LENGTH
			if _player_step_i % 2 == 0:
				player_bird.play_animation(1, 0.45)
			else:
				player_bird.play_animation(7, 0.45)
	
	
	if abs(_b_last_press - _a_last_press) <= 4 and _b_last_press > 0 and _a_last_press > 0:
		_b_last_press = -1
		_a_last_press = -1
		squatting = true
		
		player_bird.play_animation(3, 1.0)
		$Sounds/Rustle.play()
		
		return
	
	# Player made an unnecessary A press 4 ticks ago and did not press B.
	# Because the game must wait 4 ticks before doing this to check if the player presses B, 
	# this technically leads to 4 ticks of delay between the animation and the actual button press.
	if root.metronome.tick - _a_last_press > 4 and _a_last_press > 0:
		if _step_was_unnecessary:
			print("Hey, watch it!")
			$Sounds/CartoonStump0.play()
			player_bird.play_animation(20, 0.6)
			root.input_tracker.perfect_loss.emit()
			_step_was_unnecessary = false
