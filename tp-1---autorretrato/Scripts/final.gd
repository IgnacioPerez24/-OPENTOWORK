extends Node2D

func _ready() -> void:
	$AnimationPlayer.play("final")
func exit_game():
	get_tree().quit()
