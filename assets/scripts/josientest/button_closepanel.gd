extends Button

@export var panel_to_close : Control

func _ready():
	self.pressed.connect(_button_pressed)

func _button_pressed():
	if panel_to_close != null and SinterGlobal.panel_fade_manager != null:
		SinterGlobal.panel_fade_manager._start_close_panel(panel_to_close)
