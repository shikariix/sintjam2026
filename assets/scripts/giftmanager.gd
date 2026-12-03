extends Node
class_name GiftManager

var purchased_gifts: Array[Gift_Data]
var max_gifts: int = 6 #maybe not hardcoded

var animated_gift
var animation_start_pos : Vector2

func _ready():
	if SinterGlobal.gift_manager == null:
		SinterGlobal.gift_manager = self

func add_purchased_gift(new_gift: Gift_Data) -> void:
	purchased_gifts.append(new_gift)
	if animated_gift != null:
		animated_gift._start_tumble(new_gift.texture, animation_start_pos)
	
	#immediately after adding gift, check if we've reached the max amount
	if (!can_add_gift()):
		SinterGlobal.scene_manager._sintertoys_to_dorp()

func can_add_gift() -> bool:
	return purchased_gifts.size() < max_gifts
