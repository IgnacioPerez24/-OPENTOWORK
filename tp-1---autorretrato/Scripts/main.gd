extends Node2D

const ICON = preload("res://icon.svg")

func _ready() -> void:
	
	var dialogue : Dialogue = Dialogue.new("HOlaaa" , 10, ICON)
	
	GAME_MANAGER.dialogue_manager.Put_One_Dialogue(dialogue, 1)
