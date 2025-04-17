extends Control

enum type {P,H,E,EXIT}
 
var level = 1
var dialogue_selected : type
var dialogue_value : int = 0

const INTRO : String = "res://Dialogues/Player Dialog/INTRO.txt"
const INTRO_L : String = "res://Dialogues/Player Dialog/INTRO_L.txt"

const SKILL : String = "res://Dialogues/Player Dialog/SKILL.txt"
const SKILL_L : String = "res://Dialogues/Player Dialog/SKILL_L.txt"

const EXP : String = "res://Dialogues/Player Dialog/EXP.txt"
const EXP_L : String = "res://Dialogues/Player Dialog/EXP_L.txt"

const EXIT : String = "res://Dialogues/Player Dialog/EXIT.txt"


func _process(delta: float) -> void:
	if GAME_MANAGER.dialogue_manager.is_showing_dialogues:
		hide()
	else:
		show()

func _on_presentarse_pressed() -> void:
	send_dialogue(type.P)
	dialogue_selected = type.P


func _on_habilidades_pressed() -> void:
	send_dialogue(type.H)
	dialogue_selected = type.H


func _on_experiencia_pressed() -> void:
	send_dialogue(type.E)
	dialogue_selected = type.E


func _on_huir_pressed() -> void:
	send_dialogue(type.EXIT)
	dialogue_selected = type.EXIT


func _on_decir_verdad_pressed() -> void:
	send_dialogue(dialogue_selected, true)


func _on_mentir_pressed() -> void:
	send_dialogue(dialogue_selected, false)

func send_dialogue(dialogue_selected_type : type, verdad : bool = true):
	match level:
		1:
			match dialogue_value:
				0:
					if dialogue_selected_type == type.P:
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(INTRO), 0.1)
				1:
					$Recruiter.exit()
			dialogue_value += 1

		2:
			match dialogue_value:
				0:
					if dialogue_selected_type == type.P:
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(INTRO), 0.1)
				1:
					$Recruiter.intro_message()
				2:
					if dialogue_selected_type == type.H:
						var path = SKILL if verdad else SKILL_L

						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(path), 0.1)
						$Recruiter.exit(verdad)
			dialogue_value += 1

		3:
			match dialogue_value:
				0:
					GAME_MANAGER.dialogue_manager.Put_Dialogue(
						GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(INTRO), 0.1)
				1:
					$Recruiter.intro_message()
				2:
					if dialogue_selected_type == type.E:
						var path = EXP if verdad else EXP_L
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(path), 0.1)
						$Recruiter.exit(verdad)
			dialogue_value += 1

		4:
			match dialogue_value:
				0:
					GAME_MANAGER.dialogue_manager.Put_Dialogue(
						GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(INTRO_L), 0.1)
				1:
					$Recruiter.intro_message()
				2:
					if dialogue_selected_type == type.E:
						var path = EXP if verdad else EXP_L
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(path), 0.1)
				3:
					if dialogue_selected_type == type.H:
						var path = SKILL if verdad else SKILL_L
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(path), 0.1)
						$Recruiter.exit()
			dialogue_value += 1

#func send_dialogue(dialogue_selected_type : type, verdad : bool = true):
	#dialogue_value += 1
#
	#var path := ""
#
	#match level:
		#1:
			#match dialogue_selected_type:
				#type.P:
					#path = INTRO
				#type.EXIT:
					#path = EXIT
		#2:
			#match dialogue_selected_type:
				#type.P:
					#path = INTRO
				#type.H:
					#path = SKILL
				#type.EXIT:
					#path = EXIT
		#3:
			#match dialogue_selected_type:
				#type.P:
					#path = INTRO
				#type.E:
					#path = EXP
				#type.EXIT:
					#path = EXIT 
		#4:
			#match dialogue_selected_type:
				#type.P:
					#path = INTRO_L
				#type.H:
					#path = SKILL_L
				#type.E:
					#path = EXP_L
				#type.EXIT:
					#path = EXIT
#
	#if path == "":
		#match dialogue_selected_type:
			#type.P:
				#path = INTRO if verdad else INTRO_L
			#type.H:
				#path = SKILL if verdad else SKILL_L
			#type.E:
				#path = EXP if verdad else EXP_L
			#type.EXIT:
				#path = EXIT
#
	#if path != "":
		#var dialogues = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(path)
		#GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogues,0.3)
