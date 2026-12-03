class_name Shop_Popup
extends PanelContainer

@onready var gift_name_label: Label = $MarginContainer/VBoxContainer/GiftName
@onready var gift_details_label: Label = $"MarginContainer/VBoxContainer/Details (optional)"
@onready var gift_texture: TextureRect = $MarginContainer/VBoxContainer/TextureRect
@onready var buy_button: Button = $MarginContainer/VBoxContainer/Button

var this_gift: Gift_Data

func _ready():
	visible = false

func display_gift(gift: Gift_Data):
	SinterGlobal.panel_fade_manager._start_open_panel(self)
	this_gift = gift
	gift_name_label.text = gift.present_name
	gift_texture.texture = gift.texture
	
func update_position(pos: Vector2):
	position = pos

func _buy_button_pressed():
	SinterGlobal.gift_manager.add_purchased_gift(this_gift)
	SinterGlobal.scene_manager.grote_boek.giftbar.add_gift_to_display(this_gift)
	SinterGlobal.panel_fade_manager._start_close_panel(self)
