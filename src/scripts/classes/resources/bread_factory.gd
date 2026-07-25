## Uhhhhh i don't have an explanation for this name
@tool class_name BreadFactory extends Resource

@export_tool_button("Convert BXCAD to resource", "FileAccess") 
var convert_tool = convert_button

func convert_button():
	bxcad_to_resource("res://assets/sprites/forklifter/fork.brcad")


func bxcad_to_resource(path: String) -> void:
	var file = FileAccess.open(path, FileAccess.READ)
	var brcad = BRCAD.from_file(file)
	ResourceSaver.save(brcad, "res://FORK.tres")
	print("Saved")
