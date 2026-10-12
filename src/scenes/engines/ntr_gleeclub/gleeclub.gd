extends GameEngine

## Whether the player's yap is closed or not.
var yap_closed := false

@onready var player_voice: AudioStreamPlayer = $Sounds/Voice2
@onready var player_wail: AudioStreamPlayer = $Sounds/Wail2
@onready var player_wail_start: AudioStreamPlayer = $Sounds/WailStart2


func _ready() -> void:
	
	if not controller.is_touchscreen_down():
		player_voice.play()


func engine_handle_inputs() -> void:
	
	if controller.is_touchscreen_down() and not yap_closed:
		
		$Sounds/Close.play()
		player_voice.stop()
