extends Node2D

func _on_area_2d_area_entered(area: Area2D) -> void:
	GAME_MANAGER.player.interactuable = self
	print("AYAYAYYY")
