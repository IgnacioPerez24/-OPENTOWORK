extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var godot: Sprite2D = $Godot

const GODOT_1 = preload("res://Sprites/World/Godot1.png")
const GODOT_2 = preload("res://Sprites/World/Godot2.png")
const GODOT_3 = preload("res://Sprites/World/Godot3.png")
const GODOT_4 = preload("res://Sprites/World/Godot4.png")
const GODOT_5 = preload("res://Sprites/World/Godot5.png")

var life : int = 100

func _process(delta: float) -> void:
	
	pass

func _on_area_2d_area_entered(area: Area2D) -> void:
	GAME_MANAGER.player.interactuable = self
	animation_player.play("recibe_hit")
	life -= 25
	match life:
		100:
			godot.texture = GODOT_1
		75:
			godot.texture = GODOT_2
		50:
			godot.texture = GODOT_3
		25:
			godot.texture = GODOT_4
		0:
			animation_player.play("destroy")

func make_recolectable():
	pass
