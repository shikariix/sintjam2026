extends Node

@export var gift : Gift_Data

func _ready():
	self.pressed.connect(_button_pressed)

func _button_pressed():
	if gift != null:
		SinterGlobal.gift_manager.add_purchased_gift(gift)
		pass #shop_popup.display_gift(gift)
