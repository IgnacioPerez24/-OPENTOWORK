extends Node

var DIALOGUE_MANAGER = preload("res://Scenes/DialogueManager.tscn")

const PLAYER_ICON = preload("res://Sprites/Icons/Player_icon.png")
const RECRUITER_ICON = preload("res://Sprites/Icons/recruiter_icon.png")
const NPC_1_ICON = preload("res://Sprites/NPCs/NPC 1 Icon.png")
const DEFAULT_ICON = preload("res://Sprites/Icons/recruiter_icon.png")

var ICONS := {
	"player": PLAYER_ICON,
	"recruiter": RECRUITER_ICON,
	"npc1" : NPC_1_ICON
}

var dialogue_manager : Dialogue_Manager
var decision_pop_up 
var decisions : Array[String] = []
var player_can_moove : bool = true

func _ready() -> void:
	pass
