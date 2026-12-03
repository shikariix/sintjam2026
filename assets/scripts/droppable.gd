extends Control

var texture_for_drop: TextureRect

func _ready() -> void:
	texture_for_drop = $HBoxContainer/TextureRect_DroppedObject

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if (!data.gift_data):
		return false
	return true
	
func _drop_data(_at_position: Vector2, data: Variant) -> void:
	data.texture = null
	SinterGlobal.gift_manager.remove_purchased_gift(data.id)
	texture_for_drop.set_texture(data.gift_data.texture)
