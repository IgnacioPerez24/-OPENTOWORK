extends Node2D

@onready var enemy: AnimatedSprite2D = $Recruiter
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	enemy.play("idle")
	animation_player.play("Intro")
