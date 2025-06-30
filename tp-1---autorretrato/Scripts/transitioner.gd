extends Control

class_name Transitioner

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var _animated_circle: TextureRect = $"Animated Circle"
@onready var _not_animated_circle: TextureRect = $"Not Animated Circle"

func _ready() -> void:
	GAME_MANAGER.transitioner = self

func Not_Animated_Circle(out:bool):
	show()
	_animated_circle.hide()
	_not_animated_circle.show()
	if out:
		animation_player.play("not animated circle out")
	else:
		animation_player.play("not animated circle in")
	
func Animated_Circle(out:bool):
	show()
	_animated_circle.show()
	_not_animated_circle.hide()
	if out:
		animation_player.play("animated circle out")
	else:
		animation_player.play("animated circle in")

func Fade(out:bool):
	show()
	_animated_circle.hide()
	_not_animated_circle.hide()
	if out:
		animation_player.play("fade_in")
	else:
		animation_player.play("fade_out")


func _on_animation_player_animation_started(anim_name: StringName) -> void:
	GAME_MANAGER.in_animation = true


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	GAME_MANAGER.in_animation = false
