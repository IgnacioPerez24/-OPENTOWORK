extends AnimatedSprite2D
class_name Recruiter

@export var Level : int = 0

const L1_INTRO : String = "res://Dialogues/Combat 1/Intro.txt"

var dialogues : Array[String]

func _ready() -> void:
	match  Level:
		1:
			dialogues.append(L1_INTRO)
	
	intro_message()

func intro_message():
	var dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(dialogues[0])
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)
