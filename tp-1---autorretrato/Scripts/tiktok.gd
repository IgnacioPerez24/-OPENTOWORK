extends Node2D

const BOTTLE = preload("res://Scenes/TikToks/Bottle.tscn")
const CURSO = preload("res://Scenes/TikToks/Curso.tscn")
const DUBAI = preload("res://Scenes/TikToks/Dubai.tscn")
const JABON = preload("res://Scenes/TikToks/Jabon.tscn")
const LATA = preload("res://Scenes/TikToks/Lata.tscn")
const NPC_ = preload("res://Scenes/TikToks/Npc.tscn")
const PALO = preload("res://Scenes/TikToks/Palo.tscn")
const PRENSA = preload("res://Scenes/TikToks/Prensa.tscn")
const WILD = preload("res://Scenes/TikToks/Wild.tscn")

@onready var tiktok_container: PanelContainer = $"CanvasLayer/Tiktok Actal"

var vid_1 
var vid_2
var vid_3

var actual_video : int = 1
var viendo_video : bool = false

func _ready() -> void:
	GAME_MANAGER.Tiktok_Canvas = self

func start():
	tiktok_container.hide()
	
	match GAME_MANAGER.level:
		1:
			vid_1 = JABON
			vid_2 = BOTTLE
			vid_3 = LATA
			viendo_video = true
		2:
			vid_1 = PRENSA
			vid_2 = NPC_
			vid_3 = WILD
			viendo_video = true
		3:
			vid_1 = CURSO
			vid_2 = PALO
			vid_3 = DUBAI
			viendo_video = true
		
	if GAME_MANAGER.level > 3:
		queue_free()
	
	load_and_show_video(vid_1)
	GAME_MANAGER.player_can_moove = false
	tiktok_container.show()
	

func _process(delta: float) -> void:
	
	if not viendo_video:
		GAME_MANAGER.player_can_moove = true 
	

func change_vid(number: int):
	if not viendo_video:
		return

	actual_video += number

	if actual_video > 3:
		actual_video = 1

	if actual_video < 1:
		actual_video = 1

	match actual_video:
		1:
			load_and_show_video(vid_1)
		2:
			load_and_show_video(vid_2)
		3:
			load_and_show_video(vid_3)


func load_and_show_video(scene: PackedScene):
	clear_videos()

	if scene:
		call_deferred("_deferred_instance_video", scene)

func _deferred_instance_video(scene: PackedScene):
	var instance = scene.instantiate()
	tiktok_container.add_child(instance)



func clear_videos():
	for child in tiktok_container.get_children():
		child.queue_free()

func _input(event: InputEvent) -> void:
	if viendo_video:
		if Input.is_action_pressed("next_vid"):
			change_vid(1)
		elif Input.is_action_pressed("previous_vid"):
			change_vid(-1)
		elif Input.is_action_pressed("exit_vid"):
			viendo_video = false
			actual_video = 4
			clear_videos()
			return
