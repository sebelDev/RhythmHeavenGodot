## A frame of a BRCAD animation, composed of several [SpritePart]s or cells aligned together to create a full picture
class_name CellSprite extends Resource

@export_storage var unk: int
## [code]SpritePart[/code]s that form this Sprite
@export var parts: Array[CellSpritePart] = []
@export_storage var parts_count: int
