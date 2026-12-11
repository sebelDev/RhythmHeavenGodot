extends CanvasLayer

signal menu_shown
signal menu_hidden

@onready var menu: ColorRect = $Menu

@onready var _volume_label: Label = $Menu/MarginContainer/Elements/VolumeLabel

func show_menu() -> void:
	
	menu_shown.emit()
	menu.visible = true


func hide_menu() -> void:
	
	menu_hidden.emit()
	menu.visible = false


func _ready() -> void:
	
	$Menu/MarginContainer/DoneButton.pressed.connect(hide_menu)
	menu.visible = false


func _on_volume_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(0, value)
	_volume_label.text = "Volume (%s)" % str(value)
	$UiPolish/Click.play()
