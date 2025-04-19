extends Node

var DIALOGUE_MANAGER = preload("res://Scenes/DialogueManager.tscn")

const PLAYER_ICON = preload("res://Sprites/Icons/Player_icon.png")
const RECRUITER_ICON = preload("res://Sprites/Icons/recruiter_icon.png")
const DEFAULT_ICON = preload("res://Sprites/Icons/recruiter_icon.png")

var NPC_ICON = preload("res://Sprites/NPCs/NPC 1 Icon.png")

var ICONS := {
	"player": PLAYER_ICON,
	"recruiter": RECRUITER_ICON,
	"npc" : NPC_ICON
}

var dialogue_manager : Dialogue_Manager
var decision_pop_up 
var decisions : Array[String] = []
var player : Player
var player_can_moove : bool = true
var battle_level = 0
var level = 1

func _ready() -> void:
	pass

func reload_icons() -> void:
	ICONS = {
	"player": PLAYER_ICON,
	"recruiter": RECRUITER_ICON,
	"npc" : NPC_ICON
}
