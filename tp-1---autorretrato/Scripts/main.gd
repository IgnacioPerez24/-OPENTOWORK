extends Node2D

const PLAYER_ICON = preload("res://Sprites/Icons/Player_icon.png")

var dialogues : Array[Dialogue] = [
]

func _ready() -> void:
	
	var dialogue : Dialogue = Dialogue.new("HOlaaa" , 10, PLAYER_ICON , true)
	
	GAME_MANAGER.dialogue_manager.Put_One_Dialogue(dialogue, 0.1)
