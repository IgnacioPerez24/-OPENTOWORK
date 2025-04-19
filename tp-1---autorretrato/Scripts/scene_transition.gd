extends Control

const BATTLE = preload("res://Scenes/battle.tscn")
const LEVEL_1 = preload("res://Scenes/Levels/Level 1.tscn")

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	hide()
	GAME_MANAGER.scene_transition = self

func change_to_combat():
	GAME_MANAGER.battle_level += 1
	GAME_MANAGER.change_scene(BATTLE)

func change_to_world():
	GAME_MANAGER.level += 1
	GAME_MANAGER.change_scene(LEVEL_1)

func start():
	show()
	if GAME_MANAGER.current_phase == "World":
		animation_player.play("transition_in")
	else:
		animation_player.play("transition_out")
