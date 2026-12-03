class_name Draggable
extends TextureRect

##object can be picked up and moved around scene
##object can be dropped on specific spots on map
##dropping makes it disappear and connects it to information on map point

var gift_data: Gift_Data
var id: int

func _get_drag_data(_at_position: Vector2) -> Variant:
	if (!gift_data):
		return
	
	var preview_texture = TextureRect.new()
	preview_texture.texture = texture
	preview_texture.expand_mode = EXPAND_FIT_WIDTH_PROPORTIONAL
	preview_texture.size = Vector2(50,50)
	
	var preview = Control.new()
	preview.add_child(preview_texture)
	
	set_drag_preview(preview)
	return self

func set_gift(gift: Gift_Data) -> void:
	gift_data = gift
	texture = gift_data.texture

func remove_gift() -> void: 
	hide()
