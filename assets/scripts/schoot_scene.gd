extends Control
class_name SchootScene

@export var display_kid : Display_Kid
@export var kid_visual : Control
@export var children_foreground : Control
@export var speech_bubble : Control
@export var spoken_text : Control
@export var next_button : Button

var current_index
var scene_tween : Tween
var kid_tween : Tween
var text_tween : Tween

const sint_blurbs = ["Aha!", "Ohoho!", "Hmhm!", "Ah aha!", "Heuheu!", "Oho!"]

func _ready():
	next_button.pressed.connect(_button_pressed)
	_start_mainmenu()

func _start_mainmenu():
	children_foreground.visible = false
	speech_bubble.visible = false
	next_button.visible = false
	spoken_text.visible_characters = 0

func _start_schootscene(delay_time : float = .8):
	SinterGlobal.panel_fade_manager._close_panel(kid_visual)
	if scene_tween != null:
		scene_tween.kill()
	scene_tween = get_tree().create_tween()
	scene_tween.tween_callback(_fade_to_kid)
	scene_tween.tween_interval(delay_time)
	scene_tween.tween_callback(_show_children)
	scene_tween.tween_interval(delay_time)
	scene_tween.tween_callback(_show_speechbubble)
	scene_tween.tween_interval(delay_time)
	scene_tween.tween_callback(_reveal_text)

func _fade_to_kid(index : int = 0):
	current_index = index
	if kid_tween != null:
		kid_tween.kill()
	kid_tween = get_tree().create_tween()
	kid_tween.tween_callback(_fadeout_kid)
	kid_tween.tween_interval(SinterGlobal.panel_fade_manager.fade_time + .2)
	kid_tween.tween_callback(_set_kid_display)
	kid_tween.tween_callback(_fadein_kid)
	kid_tween.tween_interval(SinterGlobal.panel_fade_manager.fade_time)
	kid_tween.tween_callback(_reveal_text)

func _fadeout_kid():
	SinterGlobal.panel_fade_manager._start_close_panel(kid_visual)

func _fadein_kid():
	SinterGlobal.panel_fade_manager._start_open_panel(kid_visual)

func _set_kid_display():
	display_kid._apply_kid_data(SinterGlobal.kids[current_index])

func _show_children():
	SinterGlobal.panel_fade_manager._start_open_panel(children_foreground)

func _show_speechbubble():
	SinterGlobal.panel_fade_manager._start_open_panel(speech_bubble)

func _reveal_text():
	spoken_text.text = SinterGlobal.kids[current_index].request
	var text_length = SinterGlobal.kids[current_index].request.length()
	if text_tween != null:
		text_tween.kill()
	text_tween = get_tree().create_tween()
	text_tween.tween_property(spoken_text, "visible_characters", text_length + 5, .04 * text_length)
	text_tween.tween_callback(_reveal_button)

func _reveal_button():
	next_button.text = sint_blurbs[current_index]
	SinterGlobal.panel_fade_manager._start_open_panel(next_button)

func _button_pressed():
	if SinterGlobal.audio_manager != null:
		SinterGlobal.audio_manager._play_sinterpraat(current_index)
	if current_index < 5: # should be 5
		_fade_to_kid(current_index + 1)
		spoken_text.visible_characters = 0
		SinterGlobal.panel_fade_manager._start_close_panel(next_button)
		next_button.visible = false
	else:
		SinterGlobal.scene_manager._opschoot_to_sintertoys()
