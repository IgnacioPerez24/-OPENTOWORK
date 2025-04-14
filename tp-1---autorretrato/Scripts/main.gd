extends Node2D

const PLAYER_ICON = preload("res://Sprites/Icons/Player_icon.png")
const RECRUITER_ICON = preload("res://Sprites/Icons/recruiter_icon.png")


func _ready() -> void:
	
	var dialogues = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt("res://Dialogues/main_dialog.txt")
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogues, 0.1)


func _puerta_entered(body: Node2D) -> void:
	if body is Player:
		GAME_MANAGER.decision_pop_up.Show_Decision("Ya te vas?")
