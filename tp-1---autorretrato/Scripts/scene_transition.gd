extends Control

const BATTLE = preload("res://Scenes/battle.tscn")
const LEVEL_1 = preload("res://Scenes/Levels/Level 1.tscn")
const FINAL = preload("res://Scenes/FINAL.tscn")

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var going_to_world := false

func _ready() -> void:
	hide()
	animation_player.animation_finished.connect(_on_animation_finished)

func change_to_combat():
	GAME_MANAGER.current_phase = "Combat"
	GAME_MANAGER.battle_level += 1
	GAME_MANAGER.change_scene(GAME_MANAGER.BATTLE)

func change_to_world():
	
	GAME_MANAGER.current_phase = "World"
	GAME_MANAGER.level += 1
	if GAME_MANAGER.level == 5:
		GAME_MANAGER.change_scene(GAME_MANAGER.FINAL)
	else:
		GAME_MANAGER.change_scene(GAME_MANAGER.LEVEL_1)

func start(to_world : bool = false):
	show()
	going_to_world = to_world
	if !to_world:
		animation_player.play("transition_in")
		print("Cambiando a Combate")
	else:
		animation_player.play("transition_out")
		print("Cambiando a World")

func _on_animation_finished(anim_name: String) -> void:
	GAME_MANAGER.in_animation = false
	if anim_name == "transition_out" and going_to_world:
		change_to_world()
	elif anim_name == "transition_in" and !going_to_world:
		change_to_combat()


func _on_animation_player_animation_started(anim_name: StringName) -> void:
	GAME_MANAGER.in_animation = true


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	pass # Replace with function body.
