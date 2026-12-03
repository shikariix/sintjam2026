extends Control
class_name SintertoysScene


@onready var shop_popup: Shop_Popup = $ShopPopup

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _open_popup(gift: Gift_Data):
	shop_popup.display_gift(gift)
	SinterGlobal.panel_fade_manager._open_panel(shop_popup)
