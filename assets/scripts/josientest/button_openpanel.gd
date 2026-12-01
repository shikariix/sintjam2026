extends Button

@export var panel_to_open : Control

func _ready():
	self.pressed.connect(_button_pressed)

func _button_pressed():
	if panel_to_open != null and SinterGlobal.panel_fade_manager != null:
		SinterGlobal.panel_fade_manager._start_open_panel(panel_to_open)
