extends AnimatedSprite2D
class_name Recruiter

var Level 

@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

# nivel 1
const L1_INTRO : String = "res://Dialogues/Combat 1/Intro.txt"
const L1_EXIT : String = "res://Dialogues/Combat 1/Exit.txt"
# nivel 2
const L2_INTRO : String = "res://Dialogues/Combat 2/L2_INTRO.txt"
const L2_SKILL : String = "res://Dialogues/Combat 2/L2_SKILL.txt"
const L2_EXIT_T : String = "res://Dialogues/Combat 2/L2_EXIT_T.txt"
const L2_EXIT_L : String = "res://Dialogues/Combat 2/L2_EXIT_L.txt"
# nivel 3
const L3_INTRO : String = "res://Dialogues/Combat 3/L3_INTRO.txt"
const L3_EXP : String = "res://Dialogues/Combat 3/L3_EXP.txt"
const L3_EXIT_T : String = "res://Dialogues/Combat 3/L3_EXIT_T.txt"
const L3_EXIT_L : String = "res://Dialogues/Combat 3/L3_EXIT_L.txt"
# nivel 4
const L4_INTRO : String = "res://Dialogues/Combat 4/L4_INTRO.txt"
const L4_SKILL : String = "res://Dialogues/Combat 4/L4_SKILL.txt"
const L4_EXP : String = "res://Dialogues/Combat 4/L4_EXP.txt"
const L4_EXIT : String = "res://Dialogues/Combat 4/L4_EXIT.txt"

const RECRUITER_1_ICON = preload("res://Sprites/Icons/recruiter1.png")
const RECRUITER_2_ICON = preload("res://Sprites/Icons/recruiter2.png")
const RECRUITER_3_ICON = preload("res://Sprites/Icons/recruiter3.png")
const RECRUITER_4_ICON = preload("res://Sprites/Icons/recruiter4.png")

var dialogues : Array[String]
var is_playing_main_anim : bool = false
var play_and_stay_anim : bool = false

func _ready() -> void:
	Level = GAME_MANAGER.battle_level
	match Level:
		1:
			play("1-Idle")
			GAME_MANAGER.RECRUITER_ICON = RECRUITER_1_ICON
			GAME_MANAGER.reload_icons()
			dialogues.append(L1_INTRO)
		2:
			play("2-Idle")
			GAME_MANAGER.RECRUITER_ICON = RECRUITER_2_ICON
			GAME_MANAGER.reload_icons()
			dialogues.append(L2_INTRO)
		3:
			play("3-Idle")
			GAME_MANAGER.RECRUITER_ICON = RECRUITER_3_ICON
			GAME_MANAGER.reload_icons()
			dialogues.append(L3_INTRO)
		4:
			play("4-Idle")
			GAME_MANAGER.RECRUITER_ICON = RECRUITER_4_ICON
			GAME_MANAGER.reload_icons()
			dialogues.append(L4_INTRO)
	
	intro_message()

func intro_message():
	var dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(dialogues[0])
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)

func exit(response : bool = true):
	var dialogue
	
	match Level:
		1:
			GAME_MANAGER.in_animation = true
			play_main_anim()
			await animation_finished
			get_tree().create_timer(1).timeout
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
			GAME_MANAGER.in_animation = true
			play_main_anim()
			await animation_finished
			get_tree().create_timer(1).timeout
			dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L4_EXIT)
		
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)
	await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
	
	GAME_MANAGER.scene_transition.start(true)

func skills(response : bool = true):
	var dialogue 
	
	match Level:
		2:
			dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L2_SKILL)
		4:
			dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L4_SKILL)
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)

func experience(response : bool = true):
	var dialogue
	
	match  Level:
		3:
			dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L3_EXP)
		4:
			dialogue = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(L4_EXP)
	
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogue, 0.1)

func play_main_anim():
	
	var player_animation = str(Level) + "-Anim"
	play(player_animation)
	
	if Level == 4:
		play_and_stay_anim
	else:
		is_playing_main_anim = true
	

func play_idle_anim():
	var player_animation = str(Level) + "-Idle"
	play(player_animation)

func _on_animation_finished() -> void:
	if play_and_stay_anim:
		pause()
	elif is_playing_main_anim: 
		is_playing_main_anim = false
		play_idle_anim()


func _on_frame_changed() -> void:
	if GAME_MANAGER.battle_level == 4:
		if frame == 10:
			audio.play()
