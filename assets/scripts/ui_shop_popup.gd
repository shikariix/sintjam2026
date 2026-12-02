class_name Shop_Popup
extends PanelContainer

@onready var gift_name_label = $MarginContainer/VBoxContainer/GiftName
@onready var gift_details_label = $"MarginContainer/VBoxContainer/Details (optional)"
@onready var gift_texture = $MarginContainer/VBoxContainer/TextureRect
@onready var buy_button = $MarginContainer/VBoxContainer/Button

var this_gift: Gift_Data

func _ready():
	visible = false

func display_gift(gift: Gift_Data):
	SinterGlobal.panel_fade_manager._open_panel(self)
	this_gift = gift
	gift_name_label = gift.present_name
	gift_texture.texture = gift.texture
	
func update_position(pos: Vector2):
	position = pos

func _buy_button_pressed():
	SinterGlobal.gift_manager.add_purchased_gift(this_gift)
