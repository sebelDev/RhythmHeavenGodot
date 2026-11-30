@tool
extends ColorRect

@export_tool_button("Redraw", "CanvasItem") var redraw = func():
	queue_redraw()

@export var beats_visible: int = 8

@export var metronome: Metronome
@export var input_tracker: InputTracker

@export var font: Font

var x_offset: float = 128.0

func _ready() -> void:
	queue_redraw()


func _process(delta: float) -> void:
	
	if metronome == null:
		return
	
	if Engine.is_editor_hint():
		return
	queue_redraw()


func _draw() -> void:
	
	draw_rect(Rect2(x_offset - 1, 0, 2, size.y), Color.WHITE)
	
	var beat_width = size.x / beats_visible
	for i in beats_visible + 1:
		var x = (i * beat_width) - (fmod(metronome.beat, 1) * beat_width) + x_offset - 6.0
		
		if x < 0.0 or x > size.x:
			continue
		
		draw_rect(Rect2(x-1, 0, 2, size.y), Color.DARK_GRAY)
		
		var beat = floori(metronome.beat) + i
		draw_string(font, Vector2(x, 16.0), str(beat), HORIZONTAL_ALIGNMENT_LEFT)
	
	# Draw callables as triangles
	for tick in metronome.schedule:
		var x = (float(tick)/48.0*beat_width) - (metronome.beat * beat_width) + x_offset
		if x < 0.0 or x > size.x:
			continue
		
		var y = 0.0
		for c in metronome.schedule.get(tick):
			var size = 12.0
			draw_rect(Rect2(x-(size), y-(size/2.0), size, size), Color(1.0, 1.0, 0.0))
			y -= size + 2.0
	
	if input_tracker == null:
		return
	
	# Draw cues as dots
	for cue in input_tracker.cues:
		var radius = 15.0
		var x = (float(cue.tick)/48.0*beat_width) - (metronome.beat * beat_width) + x_offset
		
		var colour: Color = Color.WHITE
		
		if cue.satisfied:
			var result = cue.results.get(0)
			
			if abs(result) < 3:
				colour = Color.GREEN
			elif abs(result) < 4:
				colour = Color.ORANGE_RED
			else:
				colour = Color(0.5, 0.5, 0.5)
		
		draw_circle(Vector2(x - (radius/2.0), (size.y/2.0) - (radius/2.0)), radius, colour)
		draw_string(font, Vector2(x - (radius/2.0) - 2.0, 0.0 + size.y/2.0), str(cue.actions.get(0)), HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(0, 0, 0))
