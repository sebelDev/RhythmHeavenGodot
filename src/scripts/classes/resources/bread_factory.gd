## Uhhhhh i don't have an explanation for this name
@tool class_name BreadFactory extends Resource

@export_tool_button("Convert BXCAD to resource", "FileAccess") 
var convert_tool = convert_button

func convert_button():
	bxcad_to_resource("res://assets/sprites/forklifter/fork.brcad", "res://FORK.tres")


func bxcad_to_resource(path: String, path1: String = "") -> void:
	var file = FileAccess.open(path, FileAccess.READ)
	
	if path.ends_with(".brcad"):
		var brcad = BRCAD.from_file(file)
		
		if path1.is_empty():
			path1 = path.replace(".brcad", ".tres")
		
		ResourceSaver.save(brcad, path1)
		print("Saved")
	elif path.ends_with(".bccad"):
		file.big_endian = false
		var bccad = BCCAD.from_bytes(file.get_buffer(file.get_length()))
		
		if path1.is_empty():
			path1 = path.replace(".bccad", ".tres")
		
		ResourceSaver.save(bccad, path1)
		print("Saved BCCAD")
