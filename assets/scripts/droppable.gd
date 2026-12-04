extends Control
class_name Droppable

@onready var texture_for_drop: TextureRect = $HBoxContainer/TextureRect_DroppedObject
@onready var kid_container: Display_Kid = $HBoxContainer/KidSize/KidContainer
var dropped_gift: Gift_Data

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if (!data.gift_data):
		return false
	return true
	
func _drop_data(_at_position: Vector2, data: Variant) -> void:
	data.texture = null
	dropped_gift = data.gift_data
	kid_container._apply_gift_data(data.gift_data)
	texture_for_drop.set_texture(data.gift_data.texture)
	SinterGlobal.scene_manager.dorp._increase_kids_with_gift()
