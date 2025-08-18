extends Node2D

@onready var name_button: Button = $CanvasLayer/Panel/Button
@onready var line_edit: LineEdit = $CanvasLayer/Panel/LineEdit

func  _ready() -> void:
	$CanvasLayer/Panel.hide()

func _on_jugar_pressed() -> void:
	if GAME_MANAGER.Tiktok:
		GAME_MANAGER.player_name = "Adicto al TikTok"
		GAME_MANAGER.change_scene(GAME_MANAGER.LEVEL_1)
	else:
		$CanvasLayer/PanelContainer.hide()
		$CanvasLayer/Panel.show()

func _process(delta: float) -> void:
	if line_edit.text == "" and name_button.disabled == false:
		name_button.disabled = true
	else : 
		name_button.disabled = false

func _on_salir_pressed() -> void:
	get_tree().free()


func _on_tik_tok_pressed() -> void:
	
	GAME_MANAGER.Tiktok = not GAME_MANAGER.Tiktok
	print(GAME_MANAGER.Tiktok)


func _on_name_button_pressed() -> void:
	GAME_MANAGER.player_name = $CanvasLayer/Panel/LineEdit.text
	GAME_MANAGER.change_scene(GAME_MANAGER.LEVEL_1)
