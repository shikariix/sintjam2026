extends Node
class_name Display_Kid

@export var debug_data : Kid_Data
@export var debug_gift : Gift_Data
@export var base_material_src : Material
@export var hair_material_src : Material
@export var image_side : SIDE = SIDE.LEFT
@export var kid_textures : Texture_List

@export_category("Kid node references")
@export var text_container : VBoxContainer
@export var kid_name : Label
@export var kid_sweetness : Label
@export var kid_request : Label
@export var kid_enjoyment : Label
@export var score_stars : TextureProgressBar
@export var received_gift : Array[TextureRect]
@export var kid_image_left : Control
@export var kid_image_right : Control
@export var kid_base_visuals : Array[TextureRect]
@export var kid_hair_visuals : Array[TextureRect]
@export var kid_base_line_visuals : Array[TextureRect]

var current_kid : Kid_Data
var base_material : Material
var hair_material : Material

enum SIDE { LEFT = 0, RIGHT = 1 }
enum STATE { INFO = 0, SCORE = 1 }

func _ready():
	if debug_data != null:
		_apply_kid_data(debug_data)
	
	# swap between left / right version of row in book scene
	if text_container != null:
		if image_side == SIDE.RIGHT:
			text_container.layout_direction = Control.LAYOUT_DIRECTION_RTL
	if kid_image_left != null:
		kid_image_left.visible = (image_side == SIDE.LEFT)
	if kid_image_right != null:
		kid_image_right.visible = (image_side == SIDE.RIGHT)

func _set_state(state : STATE):
	if kid_request != null:
		kid_request.visible = (state == STATE.INFO)
	if kid_sweetness != null:
		# THIS SHOULD ACTUALLY BE BASED ON GAMEMODE
		kid_sweetness.visible = (state == STATE.INFO)
	if kid_enjoyment != null:
		kid_enjoyment.visible = (state == STATE.SCORE)
	if score_stars != null:
		score_stars.visible = (state == STATE.SCORE)
	for gift_visual in received_gift:
		gift_visual.visible = (state == STATE.SCORE)
	if kid_textures != null:
		for line_visual in kid_base_line_visuals:
			line_visual.texture = kid_textures.textures[4]

func _apply_kid_data(data : Kid_Data):
	current_kid = data
	
	# set text fields based on kid data (for book scene)
	if kid_name != null:
		kid_name.text = data.name
	if kid_sweetness != null:
		# sweetness text is based on the float in the kid data, and then picks the best comment for that
		kid_sweetness.text = data.name + Kid_Data.sweetness_comments[int(floor(data.sweetness * 1.1 * (Kid_Data.sweetness_comments.size() - 1)))]
	if kid_request != null:
		kid_request.text = '\"' + data.request + '\"'
	
	# set local materials, and set parameters based on kid data
	if base_material == null:
		base_material = base_material_src.duplicate()
		for visual : TextureRect in kid_base_visuals:
			visual.material = base_material
	if hair_material == null:
		hair_material = hair_material_src.duplicate()
		for visual : TextureRect in kid_hair_visuals:
			visual.material = hair_material
	
	base_material.set_shader_parameter('skin_color', Kid_Data.skincolor_coords[int(data.skin_color)])
	base_material.set_shader_parameter('shirt_color', Kid_Data.clothescolor_coords[int(data.shirt_color)])
	base_material.set_shader_parameter('pants_color', Kid_Data.clothescolor_coords[int(data.pants_color)])
	base_material.set_shader_parameter('shoes_color', Kid_Data.clothescolor_coords[int(data.shoes_color)])
	hair_material.set_shader_parameter('attribute_color', Kid_Data.haircolor_coords[int(data.hair_color)].y)
	hair_material.set_shader_parameter('current_cell', Kid_Data.hairstyle_coords[int(data.hair_style)])
	
	if debug_gift != null:
		_apply_gift_data(debug_gift)
	else:
		_set_state(STATE.INFO)

func _apply_gift_data(data : Gift_Data):
	if current_kid == null:
		print("display_kid.gd error: should apply kid data before applying gift data")
		return 0.0
	
	_set_state(STATE.SCORE)
	var diff = abs(current_kid.perfect_gift.genieten - data.genieten)
	diff += abs(current_kid.perfect_gift.populair - data.populair)
	diff += abs(current_kid.perfect_gift.actief - data.actief)
	var enjoyment = clamp(1.0 - diff * .333, 0.0, 1.0)
	var display_enjoyment : int = round(enjoyment * 5.0)
	if kid_enjoyment != null:
		kid_enjoyment.text = current_kid.name + Kid_Data.enjoyment_comments[display_enjoyment]
		#kid_enjoyment.text = data.present_name + ": " + current_kid.name + Kid_Data.enjoyment_comments[display_score]
	if kid_textures != null:
		for line_visual in kid_base_line_visuals:
			line_visual.texture = kid_textures.textures[display_enjoyment]
	for gift_visual in received_gift:
		gift_visual.texture = data.texture
	
	# dummy code for gamemode where score is based on if you match kid enjoyment to kid sweetness
	var score = enjoyment
	var display_score = display_enjoyment
	var sweetness_gamemode = false
	if sweetness_gamemode:
		score = clamp(1.0 - abs(current_kid.sweetness - enjoyment), 0.0, 1.0)
		display_score = round(score * 5.0)
		pass
	
	if score_stars != null:
		score_stars.value = display_score
	
	return score
