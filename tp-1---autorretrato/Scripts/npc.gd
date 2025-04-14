extends Node2D
class_name NPC

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var npc_name : String = ""
@export var icon : Texture 
@export_file("*.txt")
var dialogue_file_path: String

func interact():
	if dialogue_file_path != "":
		var dialogues = GAME_MANAGER.dialogue_manager.load_dialogues_from_txt(dialogue_file_path)
		GAME_MANAGER.dialogue_manager.Put_Dialogue(dialogues, 0.1)

func _on_area_2d_area_entered(area: Area2D) -> void:
	animation_player.play("E Anim")
	GAME_MANAGER.player.interactuable = self

func _on_area_2d_area_exited(area: Area2D) -> void:
	animation_player.play_backwards("E Anim")
	GAME_MANAGER.player.interactuable = null
