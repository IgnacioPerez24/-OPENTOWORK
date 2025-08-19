extends Node

var DIALOGUE_MANAGER = preload("res://Scenes/DialogueManager.tscn")
const SCENE_TRANSITION = preload("res://Scenes/Scene Transition.tscn")

const BATTLE = preload("res://Scenes/battle.tscn")
const LEVEL_1 = preload("res://Scenes/Levels/Level 1.tscn")
const FINAL = preload("res://Scenes/FINAL.tscn")

const PLAYER_ICON_WORK = preload("res://Sprites/Icons/Player_icon_work.png")
const DEFAULT_ICON = preload("res://Sprites/Icons/recruiter_icon.png")

var PLAYER_ICON = preload("res://Sprites/Icons/Player_icon.png")
var RECRUITER_ICON = preload("res://Sprites/Icons/recruiter_icon.png")
var NPC_ICON = preload("res://Sprites/NPCs/NPC 1 Icon.png")

const REGISTRO = preload("res://Scenes/Registro.tscn")

##       MOUSE
const BLANK = preload("res://Sprites/Mouse/Blank.png")
const MOUSE = preload("res://Sprites/Mouse/Mouse.png")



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
var current_phase : String = "World"
var scene_transition
var in_animation: bool = false
var Tiktok : bool = false
var player_has_interacted : bool = false ## Si interactuo con el npc
var player_name : String 
var Tiktok_Canvas
var Reg : Registro
var regNoti : Notification

func _ready() -> void:
	call_deferred("_init_scene_transition")
	call_deferred("_init_registro")

func reload_icons() -> void:
	ICONS = {
	"player": PLAYER_ICON,
	"recruiter": RECRUITER_ICON,
	"npc" : NPC_ICON
}

func change_scene(scene : PackedScene):
	get_tree().change_scene_to_packed(scene)

func _init_scene_transition():
	scene_transition = SCENE_TRANSITION.instantiate()
	get_tree().root.add_child(scene_transition)
	scene_transition.set_z_index(1000)
	scene_transition._ready()
	scene_transition.hide()

func _init_registro():
	if not Reg:
		Reg = REGISTRO.instantiate()
		get_tree().root.add_child(Reg)
		Reg.hide()

func toggle_mouse(state : bool = true):
	if state:
		Input.set_custom_mouse_cursor(MOUSE)
	else:
		Input.set_custom_mouse_cursor(BLANK)
