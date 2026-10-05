class_name GameMetadata extends Resource

@export var icon: Texture2D
@export var name: String
@export_multiline var description: String

@export var id: String

@export_group("Loading")
@export var practice: Script

@export var wavmark: WAVMark
@export var chart: Script

## What features will be enabled for this game. Refer to [class GameRoot].
@export var features: PackedStringArray
