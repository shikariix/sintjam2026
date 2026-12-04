extends Node
class_name SceneManager

@export var main_menu : KidRandomizer
@export var op_schoot : SchootScene
@export var sintertoys : SintertoysScene
@export var dorp : DorpScene
@export var grote_boek : GroteBoek

func _ready():
	if SinterGlobal.scene_manager == null:
		SinterGlobal.scene_manager = self
	if SinterGlobal.panel_fade_manager != null:
		_initialize()

func _initialize():
	_set_active(main_menu)
	_set_active(op_schoot)
	_set_active(sintertoys, false)
	_set_active(dorp, false)
	_set_active(grote_boek, false)
	main_menu.can_randomize = true

func _mainmenu_to_opschoot():
	SinterGlobal.kids_manager._set_random_kids()
	_set_active(main_menu, false, true)
	op_schoot._start_schootscene()
	main_menu.can_randomize = false

func _opschoot_to_sintertoys():
	_set_active(op_schoot, false, true)
	_set_active(sintertoys, true, true, SinterGlobal.panel_fade_manager.fade_time * 1.1)
	
	grote_boek.visible = true
	grote_boek._initialize()

func _sintertoys_to_dorp():
	_set_active(sintertoys, false, true)
	_set_active(dorp, true, true, SinterGlobal.panel_fade_manager.fade_time * 1.1)
	dorp._initialize()

func _grote_boek_einddisplay():
	grote_boek.toggle_book(true)
	_set_active(grote_boek, true, true)

func _restart_game():
	grote_boek.toggle_book(false)
	_set_active(grote_boek, false, true)
	_set_active(dorp, false, true)
	_set_active(main_menu, true, true, SinterGlobal.panel_fade_manager.fade_time * 1.1)
	_set_active(op_schoot, true, true, SinterGlobal.panel_fade_manager.fade_time * 1.1)
	main_menu.can_randomize = true
	op_schoot._start_mainmenu()
	

func _set_active(scene : Control, become_active : bool = true, fade : bool = false, predelay : float = 0.0):
	if become_active:
		if fade:
			SinterGlobal.panel_fade_manager._start_open_panel(scene, predelay)
		else:
			SinterGlobal.panel_fade_manager._open_panel(scene)
	else:
		if fade:
			SinterGlobal.panel_fade_manager._start_close_panel(scene, predelay)
		else:
			SinterGlobal.panel_fade_manager._close_panel(scene)
