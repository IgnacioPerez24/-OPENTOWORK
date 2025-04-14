extends Node2D

const PLAYER_ICON = preload("res://Sprites/Icons/Player_icon.png")
const RECRUITER_ICON = preload("res://Sprites/Icons/recruiter_icon.png")

#var dialogues : Array[Dialogue] = [
	#var d1 : Dialogue = Dialogue.new(PLAYER_ICON ,"Hola "),
	#var
#]

func _ready() -> void:
	
	var dialogue : Dialogue = Dialogue.new(PLAYER_ICON, "Holfffffffffffffffffa")
	var dialogue1 : Dialogue = Dialogue.new(RECRUITER_ICON, "dafasdfasdfasdfa")
	var dialogue2 : Dialogue = Dialogue.new(PLAYER_ICON, "jsjsdfsf fsg dffu sry ")
	var dialogue3 : Dialogue = Dialogue.new(RECRUITER_ICON, "25235 23 6sd sa a s")
	
	var dialogues : Array[Dialogue] = [dialogue, dialogue1, dialogue2, dialogue3]
	
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogues, 0.1)
