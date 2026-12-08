## Double Date from Rhythm Heaven Fever.
class_name RvlDoubleDate extends GameEngine

'''
Double Date

TODO:
	- [ ] Practice
		- [ ] Single weasel and boy and football kicker guy
	- [ ] Prequel features
		- [x] Soccer ball
		- [x] Basketball
		- [x] Football
	
	- [ ] All sound effects timed and pitched correctly
	- [ ] Proper, accurate visuals
	
	- [x] Perfect loss signals
	- [x] Accurate input signals
'''


## Cooldown for kicking. If the current tick is below this value, the player cannot kick
var next_kick := 0

## Whether the beat animation will be played every beat for the couple and weasels
var autobop := true

@onready var boy: BXCADRenderer = $Visuals/Couple/Boy
@onready var his_crush: BXCADRenderer = $Visuals/Couple/HisCrush

@onready var soccer_ball: InstancePlaceholder = %SoccerBall

@onready var path_soccer_bounce_0: Path2D = $Visuals/SoccerBounce0
@onready var path_soccer_bounce_1: Path2D = $Visuals/SoccerBounce1
@onready var path_soccer_bounce_2: Path2D = $Visuals/SoccerBounce2
@onready var path_soccer_bounce_3: Path2D = $Visuals/SoccerBounce3

func response(cue: InputTracker.Cue, result: int) -> void:
	
	if cue.get("ball") != null:
		cue.get("ball").queue_free()
	
	if abs(result) > 2:
		
		boy.play_animation(4, 1.0)
		
		print("Nope.")
		$Sounds/Boing.play()
		$Sounds/Crack.play()
		root.input_tracker.perfect_loss.emit()
		return
	
	print("Kicked!")
	
	root.input_tracker.accurate_input.emit(result, cue.tick)
	$Sounds/Kick.play()
	
	#if cue.metadata.get("type") == "Soccerball" or cue.metadata.get("type") == "Basketball":
	if cue.metadata.get("type") == "Football":
		$Sounds/KickFootball.play()
		his_crush.play_animation(6, 0.5)
	else:
		$Sounds/Impact.play()


func miss(cue: InputTracker.Cue) -> void:
	
	print('THE WEASELS GOT HIT.')
	root.input_tracker.perfect_loss.emit()
	
	his_crush.play_animation(7, 1.0)
	
	if cue.metadata.get("type") == "Football":
		$Sounds/Bounce.play()
		#root.metronome.schedule_callable(cue.tick + 24, $Sounds/Bounce.play)
		root.metronome.schedule_callable(cue.tick + 12, $Sounds/WeaselsHit.play)
		root.metronome.schedule_callable(cue.tick + 12, $Sounds/FootballImpact.play)
	else:
		$Sounds/WeaselsCower.play()
		root.metronome.schedule_callable(cue.tick + 32, $Sounds/Bounce.play)
	


## Beat.
func beat_animation() -> void:
	
	# If not kicking
	if not ((boy.index == 3 and boy.frame < 34) or (boy.index == 4 and boy.frame <= 20)):
		boy.play_animation(1, 0.3)
	
	if not his_crush.playing_animation:
		his_crush.play_animation(5, 0.3)


## Soccer ball cue. Sound effect is one interval after the given tick, and the input is 2 interval after.
## For remix purposes tick can be set earlier
func c_soccerball(tick: int, interval: int = 48) -> int:
	
	print('Spawning soccer ball')
	
	var cue = InputTracker.Cue.new(tick + interval*2, response, miss, self)
	cue.metadata = {"type": "Soccerball"}
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick + interval, $Sounds/Ball0.play)
	
	soccer_ball.create_instance()
	path_soccer_bounce_0.add_child(soccer_ball)
	
	return cue.tick


## Basketball cue. Sound effect is one interval after the given beat, and the input is 2 intervals after.
## This one does NOT support swing and is timed with hardcoded values
func c_basketball(tick: int, interval: int = 48) -> int:
	
	print('Spawning basketball')
	
	var cue = InputTracker.Cue.new(tick + interval*2, response, miss, self)
	cue.metadata = {"type": "Basketball"}
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick + interval, $Sounds/Basketball0.play)
	root.metronome.schedule_callable(tick + interval*(1.0 + 2.0/3.0), $Sounds/Basketball0.play)
	
	return cue.tick


## Football cue. UNAFFECTED by swing.
func c_football(tick: int, interval: int = 36) -> int:
	
	print('Spawning football')
	
	var cue = InputTracker.Cue.new(tick + interval*4, response, miss, self)
	cue.metadata = {"type": "Football"}
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick + interval*2, $Sounds/Football0.play)
	root.metronome.schedule_callable(tick + interval*3, $Sounds/Football0.play)
	
	return cue.tick


func engine_handle_inputs() -> void:
	
	if next_kick > root.metronome.tick:
		return
	
	if controller.is_action_just_pressed("a"):
		
		boy.play_animation(3, root.metronome.get_spb() * 2.0)
		
		next_kick = root.metronome.tick + 12
		var cues = root.input_tracker.process_button("a", self)
		
		if cues.is_empty():
			$Sounds/Swing.play()


func _ready() -> void:
	
	root.metronome.beat_passed.connect(func():
		if autobop:
			beat_animation()
	)
