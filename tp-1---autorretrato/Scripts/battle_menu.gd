extends Control

enum type {P,H,E,EXIT}
 
@onready var recruiter: Recruiter = $"../../Recruiter"

var level 
var dialogue_selected : type
var dialogue_value : int = 0
var has_focus : bool = false

const INTRO : String = "res://Dialogues/Player Dialog/INTRO.txt"
const INTRO_L : String = "res://Dialogues/Player Dialog/INTRO_L.txt"

const SKILL : String = "res://Dialogues/Player Dialog/SKILL.txt"
const SKILL_L : String = "res://Dialogues/Player Dialog/SKILL_L.txt"

const EXP : String = "res://Dialogues/Player Dialog/EXP.txt"
const EXP_L : String = "res://Dialogues/Player Dialog/EXP_L.txt"

const EXIT : String = "res://Dialogues/Player Dialog/EXIT.txt"

@onready var presentarse: Button = $"Background/Margin OPCIONES/VBoxContainer/HBoxContainer2/Presentarse"
@onready var habilidades: Button = $"Background/Margin OPCIONES/VBoxContainer/HBoxContainer2/Habilidades"
@onready var experiencia: Button = $"Background/Margin OPCIONES/VBoxContainer/HBoxContainer/Experiencia"
@onready var huir: Button = $"Background/Margin OPCIONES/VBoxContainer/HBoxContainer/Huir"

@onready var decir_verdad: Button = $"Background/Margin VERDAD _ MENTIRA/HBoxContainer/Decir Verdad"
@onready var mentir: Button = $"Background/Margin VERDAD _ MENTIRA/HBoxContainer/Mentir"

@onready var margin_opciones: MarginContainer = $"Background/Margin OPCIONES"
@onready var margin_verdad___mentira: MarginContainer = $"Background/Margin VERDAD _ MENTIRA"


func _ready() -> void:
	level = GAME_MANAGER.battle_level
	presentarse.grab_focus()
	decir_verdad.release_focus()
	mentir.release_focus()
	
	if GAME_MANAGER.Tiktok:
		huir.disabled = false
	else:
		huir.disabled = true

func _input(event: InputEvent) -> void:
	if not has_focus:
		has_focus = true
		presentarse.grab_focus()

func _process(delta: float) -> void:
	if GAME_MANAGER.dialogue_manager.is_showing_dialogues:
		hide()
	elif not GAME_MANAGER.in_animation:
		show()
		
		match level:
			1:
				match dialogue_value:
					0:
						habilidades.disabled = true
						experiencia.disabled = true
					
			2:
				match dialogue_value:
					0:
						habilidades.disabled = true
						experiencia.disabled = true
					1:
						presentarse.disabled = true
						habilidades.disabled = false
						
			3:
				match dialogue_value:
					0:
						habilidades.disabled = true
						experiencia.disabled = true
					1:
						presentarse.disabled = true
						experiencia.disabled = false
			4:
				match dialogue_value:
					0:
						presentarse.disabled = false
						habilidades.disabled = true
						experiencia.disabled = true
					1:
						presentarse.disabled = true
						habilidades.disabled = false
						experiencia.disabled = true
					2:
						presentarse.disabled = true
						habilidades.disabled = true
						experiencia.disabled = false

func _on_presentarse_pressed() -> void:
	dialogue_selected = type.P
	
	if not level == 4 and dialogue_value == 0:
		send_dialogue(type.P)
	else:
		margin_opciones.hide()
		margin_verdad___mentira.show()
		decir_verdad.disabled = true


func _on_habilidades_pressed() -> void:
	dialogue_selected = type.H
	margin_opciones.hide()

	if level == 4:
		margin_verdad___mentira.show()
	else:
		send_dialogue(dialogue_selected)


func _on_experiencia_pressed() -> void:
	dialogue_selected = type.E
	margin_opciones.hide()

	if level == 4:
		margin_verdad___mentira.show()
	else:
		send_dialogue(dialogue_selected)


func _on_huir_pressed() -> void:
	GAME_MANAGER.dialogue_manager.Put_Dialogue(
	GAME_MANAGER.dialogue_manager.load_dialogues_from_txt("res://Dialogues/Player Dialog/EXIT.txt"), 0.1)
	await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
	recruiter.exit()

func _on_decir_verdad_pressed() -> void:
	send_dialogue(dialogue_selected, true)
	margin_opciones.show()
	margin_verdad___mentira.hide()


func _on_mentir_pressed() -> void:
	send_dialogue(dialogue_selected, false)
	margin_opciones.show()
	margin_verdad___mentira.hide()

func send_dialogue(dialogue_selected_type : type, verdad : bool = true):
	match level:
		1:
			match dialogue_value:
				0:
					if dialogue_selected_type == type.P:
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(INTRO), 0.1)
						await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
						hide()
						recruiter.exit()
							
					else:
						recruiter.exit()
						hide()
				1:
					recruiter.exit()
					hide()
			dialogue_value += 1

		2:
			match dialogue_value:
				0:
					if dialogue_selected_type == type.P:
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
						GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(INTRO), 0.1)
						await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
						recruiter.skills()
						recruiter.play_main_anim()
					else:
						hide()
						recruiter.exit()
				1:
					if dialogue_selected_type == type.H:
						var path = SKILL if verdad else SKILL_L

						GAME_MANAGER.dialogue_manager.Put_Dialogue(
						GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(path), 0.1)
						await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
						hide()
						recruiter.exit(verdad)
					else:
						hide()
						recruiter.exit()
			dialogue_value += 1

		3:
			match dialogue_value:
				0:
					if dialogue_selected_type == type.P:
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(INTRO), 0.1)
						await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
						recruiter.experience(verdad)
						recruiter.play_main_anim()
				1:
					if dialogue_selected_type == type.E:
						var path = EXP if verdad else EXP_L
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(path), 0.1)
						await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
						recruiter.exit(verdad)
						hide()
			dialogue_value += 1

		4:
			match dialogue_value:
				0:
					if dialogue_selected_type == type.P:
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(INTRO_L), 0.1)
						await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
						recruiter.experience(verdad)
				1:
					if dialogue_selected_type == type.H:
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(SKILL_L), 0.1)
						await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
						recruiter.skills(verdad)
				2:
					if dialogue_selected_type == type.E:
						GAME_MANAGER.dialogue_manager.Put_Dialogue(
							GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(EXP_L), 0.1)
						await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
						get_tree().create_timer(1).timeout
						recruiter.exit()
						await recruiter.animation_finished
						hide()
			dialogue_value += 1

func button_grab_focus():
	if presentarse != null:
		presentarse.grab_focus()


func _on_visibility_changed() -> void:
	button_grab_focus()


func _on_margin_verdad___mentira_visibility_changed() -> void:
	decir_verdad.grab_focus()
