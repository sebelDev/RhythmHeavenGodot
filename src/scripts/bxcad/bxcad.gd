## A trait that encapsulates the basics of the BCCAD / BRCAD formats,
## Represents those files as a Godot resource
## The API here is meant to closely resemble that of flour https://github.com/patataofcourse/flour
@abstract class_name BXCAD extends Resource

@export var timestamp: int
@export_storage var texture_width: int
@export_storage var texture_height: int

## This property is not stored in the file. Meant to be manually set for Godot use
@export var texture: Texture2D
