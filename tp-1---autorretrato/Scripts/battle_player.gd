extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var confidence : int = 100
var habilities : Array[String]

func _ready() -> void:
	animated_sprite_2d.play("idle-ne")
	get_damage(20)
	

func get_damage(damage : int):
	animated_sprite_2d.play("hurt")
	confidence - damage

func _on_animated_sprite_2d_animation_looped() -> void:
	if animated_sprite_2d.animation != "idle-ne":
		animated_sprite_2d.play("idle-ne")
