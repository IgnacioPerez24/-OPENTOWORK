extends Node2D

func  _ready() -> void:
	$CanvasLayer/Panel.hide()

func _on_jugar_pressed() -> void:
	if GAME_MANAGER.Tiktok:
		GAME_MANAGER.player_name = "Adicto al TikTok"
		GAME_MANAGER.change_scene(GAME_MANAGER.LEVEL_1)
	else:
		$CanvasLayer/PanelContainer.hide()
		$CanvasLayer/Panel.show()

func _on_salir_pressed() -> void:
	get_tree().free()


func _on_tik_tok_pressed() -> void:
	
	GAME_MANAGER.Tiktok = not GAME_MANAGER.Tiktok
	print(GAME_MANAGER.Tiktok)


func _on_name_button_pressed() -> void:
	GAME_MANAGER.player_name = $CanvasLayer/Panel/LineEdit.text
	GAME_MANAGER.change_scene(GAME_MANAGER.LEVEL_1)
