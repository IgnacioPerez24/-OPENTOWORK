extends Control

var level

func _process(delta: float) -> void:
	if GAME_MANAGER.dialogue_manager.is_showing_dialogues:
		hide()
	else:
		show()
