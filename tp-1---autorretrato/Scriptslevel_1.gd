extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var level_4_anim: AnimationPlayer = $"Level 4 anim"

@onready var godot: Node2D = $Godot
@onready var godot_2: Node2D = $Godot2
@onready var godot_3: Node2D = $Godot3
@onready var godot_4: Node2D = $Godot4
@onready var godot_5: Node2D = $Godot5
@onready var npc: NPC = $Npc


func _ready() -> void:
	animation_player.play("Scene_in")
	
	if GAME_MANAGER.level == 4:
		godot.hide()
		godot_2.hide()
		godot_3.hide()
		godot_4.hide()
		godot_5.hide()
		npc.hide()
		await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
		level_4_anim.play("Nueva Habilidad")


func _on_level_4_anim_animation_started(anim_name: StringName) -> void:
	GAME_MANAGER.player_can_moove = false


func _on_level_4_anim_animation_finished(anim_name: StringName) -> void:
	GAME_MANAGER.player_can_moove = true
