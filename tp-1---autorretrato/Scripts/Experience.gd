extends Node2D

@onready var e_animation: AnimationPlayer = $"E animation"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var godot: Sprite2D = $Godot
@onready var area_2d: Area2D = $Area2D
@onready var f_sprite: Sprite2D = $"F sprite"
@onready var sound_collect: AudioStreamPlayer = $"Sound Collect"

const GODOT_1 = preload("res://Sprites/World/Godot1.png")
const GODOT_2 = preload("res://Sprites/World/Godot2.png")
const GODOT_3 = preload("res://Sprites/World/Godot3.png")
const GODOT_4 = preload("res://Sprites/World/Godot4.png")
const GODOT_5 = preload("res://Sprites/World/Godot5.png")

var life: int = 100
var target_player: Node2D
var fly_tween: Tween

func _ready() -> void:
	e_animation.play("none")

func _on_area_2d_area_entered(area: Area2D) -> void:
	var player = area.get_parent()
	if player is Player:
		GAME_MANAGER.player.interactuable = self
		animation_player.play("recibe_hit")

		# Aplicar daño
		life -= 100 if GAME_MANAGER.Tiktok else 50
		_update_life_visual()

func _update_life_visual() -> void:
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
			f_sprite.visible = false
			$StaticBody2D/CollisionShape2D.disabled = true

func make_recolectable() -> void:
	target_player = GAME_MANAGER.player
	if is_instance_valid(target_player):
		await get_tree().create_timer(0.5).timeout
		fly_to_player()

func fly_to_player() -> void:
	if not is_instance_valid(target_player):
		return

	# Cancelar tween anterior si hay
	if fly_tween and fly_tween.is_running():
		fly_tween.kill()

	fly_tween = create_tween()
	fly_tween.tween_property(self, "global_position", target_player.global_position, 0.6) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)

	fly_tween.finished.connect(_on_tween_finished)

func _on_tween_finished() -> void:
	GAME_MANAGER.player.give_exp()
	print("Player experience: " + str(GAME_MANAGER.player.godots_mined))
	sound_collect.play()
	await sound_collect.finished 
	queue_free()

func _on_area_1(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Player:
		e_animation.play("E")

func _on_area_2d_2_body_exited(body: Node2D) -> void:
	if body is Player:
		e_animation.play_backwards("E Anim")
