extends Button

@export var gamemode : SinterGlobal.GAMEMODE

func _ready():
	self.pressed.connect(_button_pressed)

func _button_pressed():
	SinterGlobal.gamemode = gamemode
	SinterGlobal.scene_manager._mainmenu_to_opschoot()
