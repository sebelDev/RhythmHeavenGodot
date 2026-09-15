class_name GameMetadata extends Resource

@export var icon: Texture2D
@export var name: String
@export_multiline var description: String

@export_group("Loading")
@export var practice: Script

@export var bgm: AudioStream
@export var wavmark: WAVMark
@export var chart: Script
