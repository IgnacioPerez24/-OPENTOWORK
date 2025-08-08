extends Sprite2D

func _ready() -> void:
	if GAME_MANAGER.level == 2:
		show()
	else:
		hide()
