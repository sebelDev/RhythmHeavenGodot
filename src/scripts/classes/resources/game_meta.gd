class_name GameMetadata extends Resource

## What texture visually represents this game in the menu
@export var icon: Texture2D

@export var name: String

@export_multiline var description: String

## Unique identifier string
@export var id: String

## Whether this game has a skill star or not.
@export var has_skill_star := false

@export_group("Loading")

## Which practice script to use
## TODO: Implement proper practice sequences
@export var practice: Script

## Indicates tempo changes and song
@export var wavmark: WAVMark

## Which HUD scene to load. Must be of class [BaseHUD].
@export var hud: PackedScene

## Which [Chart] script to use.
@export var chart: Script

## If true, the first game engine that is loaded before starting will not allow inputs.
@export var disable_input_on_load := true

## How many seconds before the game starts.
@export var seconds_before_start: float = 0.5

## The song will start playing this amount of beats after starting.[br]
## The metronome will run before the song plays.
@export var beats_before_song: float = 0.0

## When the perfect run starts.
@export var perfect_start_tick: int = 0

## When the perfect run ends. If set to -1, it will end one beat before the game does.
@export var perfect_end_tick: int = -1

## What features will be enabled for this game. Refer to [class GameRoot].
@export var features: PackedStringArray
