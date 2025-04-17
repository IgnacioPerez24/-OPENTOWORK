extends AnimatedSprite2D
class_name Recruiter

@export var Level : int = 0

# nivel 1
const L1_INTRO : String = "res://Dialogues/Combat 1/Intro.txt"
const L1_EXIT : String = "res://Dialogues/Combat 1/Exit.txt"
# nivel 2
const L2_INTRO : String = ""
const L2_SKILL : String = ""
const L2_EXIT_T : String = ""
const L2_EXIT_L : String = ""
# nivel 3
const L3_INTRO : String = ""
const L3_EXP : String = ""
const L3_EXIT_T : String = ""
const L3_EXIT_L : String = ""
# nivel 4
const L4_INTRO : String = ""
const L4_SKILL : String = ""
const L4_EXP : String = ""
const L4_EXIT : String = ""


var dialogues : Array[String]

func _ready() -> void:
	match  Level:
		1:
			dialogues.append(L1_INTRO)
	
	intro_message()

func intro_message():
	var dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(dialogues[0])
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)

func exit(response : bool = true):
	var dialogue
	
	match Level:
		1:
			dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L1_EXIT)
		2:
			if response:
				dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L2_EXIT_T)
			else:
				dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L2_EXIT_L)
		3:
			if response:
				dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L3_EXIT_T)
			else:
				dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L3_EXIT_F)
		4:
			dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L4_EXIT)
		
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)
	
	
