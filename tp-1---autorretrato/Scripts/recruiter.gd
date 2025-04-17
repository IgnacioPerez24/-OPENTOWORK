extends AnimatedSprite2D
class_name Recruiter

@export var Level : int = 0

# nivel 1
const L1_INTRO : String = "res://Dialogues/Combat 1/Intro.txt"
const L1_EXIT : String = "res://Dialogues/Combat 1/Exit.txt"
# nivel 2
const L2_INTRO : String = "res://Dialogues/Combat 2/Intro.txt"
const L2_SKILL : String = "res://Dialogues/Combat 2/Skill.txt"
const L2_EXIT_T : String = "res://Dialogues/Combat 2/Exit_T.txt"
const L2_EXIT_L : String = "res://Dialogues/Combat 2/Exit_L.txt"
# nivel 3
const L3_INTRO : String = "res://Dialogues/Combat 3/Intro.txt"
const L3_EXP : String = "res://Dialogues/Combat 3/Exp.txt"
const L3_EXIT_T : String = "res://Dialogues/Combat 3/Exit_T.txt"
const L3_EXIT_L : String = "res://Dialogues/Combat 3/Exit_L.txt"
# nivel 4
const L4_INTRO : String = "res://Dialogues/Combat 4/Intro.txt"
const L4_SKILL : String = "res://Dialogues/Combat 4/Skill.txt"
const L4_EXP : String = "res://Dialogues/Combat 4/Exp.txt"
const L4_EXIT : String = "res://Dialogues/Combat 4/Exit.txt"


var dialogues : Array[String]

func _ready() -> void:
	match Level:
		1:
			dialogues.append(L1_INTRO)
		2:
			dialogues.append(L2_INTRO)
		3:
			dialogues.append(L3_INTRO)
		4:
			dialogues.append(L4_INTRO)
	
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
				dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L3_EXIT_L)
		4:
			dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L4_EXIT)
		
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)

func skills(response : bool = true):
	var path = "res://Dialogues/Player/SKILL.txt" if response else "res://Dialogues/Player/SKILL_L.txt"
	var dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(path)
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)

func experience(response : bool = true):
	var path = "res://Dialogues/Player/EXP.txt" if response else "res://Dialogues/Player/EXP_L.txt"
	var dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(path)
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)
