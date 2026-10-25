class_name RvlFlockStep extends GameEngine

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

func single_step() -> void:
	
	pass


func engine_process() -> void:
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		
		next_step += 48
