extends Node
class_name GiftManager

var purchased_gifts: Array[Gift_Data]
var max_gifts: int = 6 #maybe not hardcoded

func _ready():
	if SinterGlobal.gift_manager == null:
		SinterGlobal.gift_manager = self

func add_purchased_gift(new_gift: Gift_Data) -> void:
	if (purchased_gifts.size() < max_gifts): 
		purchased_gifts.append(new_gift)
	
func remove_purchased_gift(index: int) -> void:
	purchased_gifts.remove_at(index)
