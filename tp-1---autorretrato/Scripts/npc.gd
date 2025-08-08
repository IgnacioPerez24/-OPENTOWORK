extends Node2D
class_name NPC

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var npc_name : String = ""
@export var icon : Texture = preload("res://Sprites/Icons/recruiter_icon.png")
@export var is_pc : bool = false
@export var is_dead : bool = false
@export_file("*.txt")
var dialogue_file_path: String
var recruiters : Array[Recruiter] 
var has_interacted  : bool = false


var L1_NPC : String = "res://Dialogues/Levels/Level 1/L1_NPC.txt"
var L1_PC_NO : String = "res://Dialogues/Levels/Level 1/L1_PC_NO.txt"
var L1_PC_SI : String = "res://Dialogues/Levels/Level 1/L1_PC_SI.txt"
var L1_PLAYER_INTRO : String = "res://Dialogues/Levels/Level 1/L1_Player_intro.txt" 

var L2_NPC : String = "res://Dialogues/Levels/Level 2/L2_NPC.txt"
var L2_PC_NO : String = "res://Dialogues/Levels/Level 2/L2_PC_NO.txt"
var L2_PC_SI : String = "res://Dialogues/Levels/Level 2/L2_PC_SI.txt"

var L3_NPC : String = "res://Dialogues/Levels/Level 3/L3_NPC.txt"
var L3_PC_NO : String = "res://Dialogues/Levels/Level 3/L3_PC_NO.txt"
var L3_PC_SI : String = "res://Dialogues/Levels/Level 3/L3_PC_SI.txt"
var L3_PLAYER_MINING : String = "res://Dialogues/Levels/Level 3/L3_Player_mining.txt"

var L4_PC_SI : String = "res://Dialogues/Levels/Level 4/L4_PC_SI.txt"
var L4_PLAYER : String = "res://Dialogues/Levels/Level 4/L4_Player.txt"

var Dead_Dialogue : String = "res://Dialogues/Levels/Level 2/Dead_Dialogue.txt"

const L_1_2_3_PC_N_INT : String = "res://Dialogues/Levels/L1_2_3_PC_N_INT.txt"

func _ready() -> void:
	if not is_pc and not is_dead:
		has_interacted = false
		GAME_MANAGER.player_has_interacted = false
		if not has_interacted and not is_dead:
			animation_player.play("Interact")
	if is_dead:
		if GAME_MANAGER.level == 2:
			$Interact.queue_free()
			show()
		else:
			hide()

func interact():	
	if not is_pc and not is_dead:
		has_interacted = true
		GAME_MANAGER.player_has_interacted = has_interacted
	match GAME_MANAGER.level:
		1:
			if is_pc and GAME_MANAGER.player.godots_mined == 5 and GAME_MANAGER.player_has_interacted:
				load_dialogue(L1_PC_SI)
				GAME_MANAGER.Reg.PC_reg = true
				await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
				GAME_MANAGER.scene_transition.start()
				
			elif is_pc and GAME_MANAGER.player.godots_mined == 5 and not GAME_MANAGER.player_has_interacted:
				load_dialogue(L_1_2_3_PC_N_INT)
			elif is_pc and GAME_MANAGER.player.godots_mined < 5 :
				load_dialogue(L1_PC_NO)
			
			elif not is_pc:
				load_dialogue(L1_NPC)
				GAME_MANAGER.Reg.NPC_reg = true
		
		2:
			if is_dead:
				load_dialogue(Dead_Dialogue)
				GAME_MANAGER.Reg.Dead_reg = true
				GAME_MANAGER.regNoti.Show_Notification(3)
			
			if is_pc and GAME_MANAGER.player.godots_mined == 5 and GAME_MANAGER.player_has_interacted:
				load_dialogue(L2_PC_SI)
				await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
				GAME_MANAGER.scene_transition.start()
			
			elif is_pc and GAME_MANAGER.player.godots_mined == 5 and not GAME_MANAGER.player_has_interacted:
				load_dialogue(L_1_2_3_PC_N_INT)
			
			elif is_pc and GAME_MANAGER.player.godots_mined < 5:
				load_dialogue(L2_PC_NO)
			
			elif not is_pc and not is_dead:
				load_dialogue(L2_NPC)
		
		3:
			if is_pc and GAME_MANAGER.player.godots_mined >= 2 and GAME_MANAGER.player_has_interacted:
				load_dialogue(L3_PC_SI)
				await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
				GAME_MANAGER.scene_transition.start()
			
			elif is_pc and GAME_MANAGER.player.godots_mined == 5 and not GAME_MANAGER.player_has_interacted:
				load_dialogue(L_1_2_3_PC_N_INT)
			
			elif is_pc and GAME_MANAGER.player.godots_mined < 2:
				load_dialogue(L3_PC_NO)
			
			elif not is_pc:
				load_dialogue(L3_NPC)
		
		4:
			if is_pc :
				load_dialogue(L4_PC_SI)
				await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
				GAME_MANAGER.scene_transition.start()

func _on_area_2d_area_entered(area: Area2D) -> void:
	animation_player.play("E Anim")
	GAME_MANAGER.player.interactuable = self
	print(GAME_MANAGER.player.interactuable)

func _on_area_2d_area_exited(area: Area2D) -> void:
	animation_player.play_backwards("E Anim")
	GAME_MANAGER.player.interactuable = null
	if not has_interacted and not is_pc and not is_dead:
		await animation_player.animation_finished
		animation_player.play("Interact")
		$Interact.show()

func load_dialogue(dialogue : String):
	GAME_MANAGER.NPC_ICON = icon
	GAME_MANAGER.reload_icons()
	var dialogues = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(dialogue)
	GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogues, 0.1)
