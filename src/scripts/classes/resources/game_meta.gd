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
@export var practice: Script

## Indicates tempo changes and song
@export var wavmark: WAVMark

@export var chart: Script

## What features will be enabled for this game. Refer to [class GameRoot].
@export var features: PackedStringArray
