extends Node2D
class_name NPC

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var npc_name : String = ""
@export var icon : Texture = preload("res://Sprites/Icons/recruiter_icon.png")
@export var is_pc : bool = false
@export_file("*.txt")
var dialogue_file_path: String
var recruiters : Array[Recruiter] 

func interact():
	if dialogue_file_path != "":
		GAME_MANAGER.NPC_ICON = icon
		GAME_MANAGER.reload_icons()
		var dialogues = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(dialogue_file_path)
		GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogues, 0.1)

func _on_area_2d_area_entered(area: Area2D) -> void:
	animation_player.play("E Anim")
	GAME_MANAGER.player.interactuable = self

func _on_area_2d_area_exited(area: Area2D) -> void:
	animation_player.play_backwards("E Anim")
	GAME_MANAGER.player.interactuable = null
