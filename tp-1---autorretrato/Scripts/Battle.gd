extends Node2D

@onready var enemy: AnimatedSprite2D = $Recruiter
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var fondo: TextureRect = $Fondo
@onready var fondo_2: TextureRect = $"Fondo 2"
@onready var fondo_3: Node2D = $"Fondo 3"
@onready var fondo_4: TextureRect = $"Fondo 4"

const BATTLE_1 = preload("res://Sprites/Backgrounds/Battle_1.png")

func _ready() -> void:
	enemy.play("idle")
	
	match GAME_MANAGER.battle_level:
		1:
			fondo.show()
			animation_player.play("1-Intro")
		2:
			fondo_2.show()
			animation_player.play("2-Intro")
		3:
			fondo_3.show()
			animation_player.play("3-Intro")
			$"Fondo 3/AnimationPlayer".play("Level 3")
		4:
			fondo_4.show()
			animation_player.play("4-Intro")
