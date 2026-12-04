extends Node
class_name PanelFadeManager

const fade_time : float = .5

var tweens_in_use : Array[Tween] = [] as Array[Tween]
var kill_tweens_after : float = 0

func _ready():
	if SinterGlobal.panel_fade_manager == null:
		SinterGlobal.panel_fade_manager = self
	if SinterGlobal.scene_manager != null:
		SinterGlobal.scene_manager._initialize()

func _process(_delta : float):
	if tweens_in_use.size() > 0:
		if kill_tweens_after < Time.get_unix_time_from_system():
			_cleanup_tweens()

func _open_panel(panel : Control):
	panel.visible = true
	panel.mouse_filter = Control.MOUSE_FILTER_STOP

func _close_panel(panel : Control):
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.visible = false

func _start_open_panel(panel : Control, predelay : float = 0):
	panel.modulate = Color(1, 1, 1, 0)
	panel.visible = true
	panel.mouse_filter = Control.MOUSE_FILTER_STOP
	var tween : Tween = get_tree().create_tween()
	tween.tween_interval(predelay)
	tween.tween_property(panel, "modulate", Color(1, 1, 1, 1), fade_time)
	tweens_in_use.append(tween)
	kill_tweens_after = max(Time.get_unix_time_from_system() + fade_time + predelay + .1, kill_tweens_after)

func _start_close_panel(panel : Control, predelay : float = 0):
	panel.visible = true
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var tween : Tween = get_tree().create_tween()
	tween.tween_interval(predelay)
	tween.tween_property(panel, "modulate", Color(1, 1, 1, 0), fade_time)
	tween.tween_property(panel, "visible", false, .01)
	tweens_in_use.append(tween)
	kill_tweens_after = max(Time.get_unix_time_from_system() + fade_time + predelay + .1, kill_tweens_after)

func _cleanup_tweens():
	for tween in tweens_in_use:
		tween.kill()
	tweens_in_use = [] as Array[Tween]
