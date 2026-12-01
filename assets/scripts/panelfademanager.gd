extends Node
class_name PanelFadeManager

const fade_time : float = .5

func _ready():
	if SinterGlobal.panel_fade_manager == null:
		SinterGlobal.panel_fade_manager = self
	if SinterGlobal.scene_manager != null:
		SinterGlobal.scene_manager._initialize()

func _start_open_panel(panel : Control):
	panel.modulate = Color(1, 1, 1, 0)
	panel.visible = true
	panel.mouse_filter = Control.MOUSE_FILTER_STOP
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(panel, "modulate", Color(1, 1, 1, 1), fade_time)
	tween.tween_property(panel, "visible", true, .01)

func _open_panel(panel : Control):
	panel.visible = true
	panel.mouse_filter = Control.MOUSE_FILTER_STOP

func _start_close_panel(panel : Control):
	panel.visible = true
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(panel, "modulate", Color(1, 1, 1, 0), fade_time)
	tween.tween_property(panel, "visible", false, .01)

func _close_panel(panel : Control):
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.visible = false
