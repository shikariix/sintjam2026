extends Control

@export var gift : Gift_Data

func _ready():
	self.pressed.connect(_button_pressed)

func _button_pressed():
	if gift != null:
		var goal_position = get_global_mouse_position()
		SinterGlobal.gift_manager.animation_start_pos = goal_position + Vector2(-50, -50)
		SinterGlobal.scene_manager.sintertoys._open_popup(gift, goal_position)
