extends Node2D

@onready var enemy: AnimatedSprite2D = $Recruiter
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var fondo: TextureRect = $Fondo
@onready var fondo_2: TextureRect = $"Fondo 2"
@onready var fondo_3: Node2D = $"Fondo 3"

const BATTLE_1 = preload("res://Sprites/Backgrounds/Battle_1.png")

func _ready() -> void:
	enemy.play("idle")
	animation_player.play("Intro")
	
	match GAME_MANAGER.battle_level:
		1:
			fondo.show()
		2:
			fondo_2.show()
		3:
			fondo_3.show()
			$"Fondo 3/AnimationPlayer".play("Level 3")
