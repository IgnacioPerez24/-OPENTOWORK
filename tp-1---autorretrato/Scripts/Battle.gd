extends Node2D

@onready var enemy: AnimatedSprite2D = $Recruiter
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var fondo: TextureRect = $Fondo

const BATTLE_1 = preload("res://Sprites/Backgrounds/Battle_1.png")

func _ready() -> void:
	enemy.play("idle")
	animation_player.play("Intro")
	
	match GAME_MANAGER.battle_level:
		1:
			fondo.texture = BATTLE_1
