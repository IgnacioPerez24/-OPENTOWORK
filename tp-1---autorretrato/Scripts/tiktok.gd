extends Node2D

const BOTTLE = "res://Scenes/TikToks/Bottle.tscn"
const CURSO = "res://Scenes/TikToks/Curso.tscn"
const DUBAI = "res://Scenes/TikToks/Dubai.tscn"
const JABON = "res://Scenes/TikToks/Jabon.tscn"
const LATA = "res://Scenes/TikToks/Lata.tscn"
const NPC_ = "res://Scenes/TikToks/Npc.tscn"
const PALO = "res://Scenes/TikToks/Palo.tscn"
const PRENSA = "res://Scenes/TikToks/Prensa.tscn"
const WILD = "res://Scenes/TikToks/Wild.tscn"

@onready var tiktok_container: PanelContainer = $"CanvasLayer/Tiktok Actal"

var vid_1 
var vid_2
var vid_3

var actual_video : int = 1 # empezamos en 1

func _ready() -> void:
	match GAME_MANAGER.level:
		1:
			vid_1 = JABON
			vid_2 = BOTTLE
			vid_3 = LATA
		2:
			vid_1 = PRENSA
			vid_2 = NPC_
			vid_3 = WILD
		3:
			vid_1 = CURSO
			vid_2 = PALO
			vid_3 = DUBAI
	
	load_and_show_video(vid_1)

func change_vid(number:int):
	actual_video += number
	if actual_video < 1:
		actual_video = 3
	elif actual_video > 3:
		actual_video = 1
	
	match actual_video:
		1:
			load_and_show_video(vid_1)
		2:
			load_and_show_video(vid_2)
		3:
			load_and_show_video(vid_3)

func load_and_show_video(scene_path: String):
	
	for child in tiktok_container.get_children():
		child.queue_free()
	
	var scene = load(scene_path)
	if scene:
		var instance = scene.instantiate()
		tiktok_container.add_child(instance)

func _input(event: InputEvent) -> void:
	if Input.is_action_pressed("next_vid"):
		change_vid(1)
	elif Input.is_action_pressed("previous_vid"):
		change_vid(-1)
