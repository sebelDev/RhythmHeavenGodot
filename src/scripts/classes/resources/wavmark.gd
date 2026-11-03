class_name WAVMark extends Resource

@export var song: AudioStream

@export var tempo_changes: Array[TempoChange]

func get_last_tempo_change(beat: float) -> TempoChange:
	
	var last: TempoChange
	
	for t in tempo_changes:
		
		if t.beat >= beat:
			
			if last == null:
				return t
			
			return last
		
		last = t
	
	return tempo_changes.get(0)


func get_time_at_tempo_change(i: int) -> float:
	
	var time := 0.0
	var x = 0
	
	for t in tempo_changes:
		
		time += (60 / t.bpm) * t.beat
		
		if x >= i:
			break
	
	return time


func get_beat_at_tempo_change(i: int) -> float:
	
	var beat := 0.0
	var x = 0
	
	for t in tempo_changes:
		
		beat += t.beat
		
		if x >= i:
			break
	
	return beat
