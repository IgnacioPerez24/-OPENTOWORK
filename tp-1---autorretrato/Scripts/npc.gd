extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var npc_name : String = ""
@export var icon : Texture 


func _on_area_2d_area_entered(area: Area2D) -> void:
	animation_player.play("E Anim")


func _on_area_2d_area_exited(area: Area2D) -> void:
	animation_player.play_backwards("E Anim")
