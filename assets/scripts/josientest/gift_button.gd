extends Control

@export var gift : Gift_Data

func _ready():
	self.pressed.connect(_button_pressed)

func _button_pressed():
	if gift != null:
		SinterGlobal.scene_manager.sintertoys._open_popup(gift, position)
		pass
