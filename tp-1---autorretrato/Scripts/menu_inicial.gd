extends Node2D

func  _ready() -> void:
	pass

func _on_jugar_pressed() -> void:
	GAME_MANAGER.change_scene(GAME_MANAGER.LEVEL_1)


func _on_salir_pressed() -> void:
	get_tree().free()


func _on_tik_tok_pressed() -> void:
	
	GAME_MANAGER.Tiktok = not GAME_MANAGER.Tiktok
	print(GAME_MANAGER.Tiktok)
