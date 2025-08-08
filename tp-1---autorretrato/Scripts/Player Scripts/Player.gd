extends CharacterBody2D
class_name Player

@export var speed = 50
@export var acceleration = 0.5
@export var run_speed = 50
@export var run_acceleration = 1
@export var friction = 1

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d_right: CollisionShape2D = $Area2D2/CollisionShape2D_right
@onready var collision_shape_2d_left: CollisionShape2D = $Area2D2/CollisionShape2D_left

var current_anim = ""
var last_direction = Vector2.RIGHT  
var habilities : Array[String] = []
var interactuable
var is_facing_right: bool = true
var is_mining: bool = false  
var godots_mined : int = 0
var lvl_3_mining_dialog : bool = false
var mining_dialog : bool = false
var has_tiktok : bool = false
var reg_active := false

func _ready() -> void:
	GAME_MANAGER.player = self
	
	
	speed = 75
	acceleration = 0.25
	run_speed = 75
	run_acceleration = 1
	friction = 1
	
	
	animated_sprite.connect("frame_changed", _on_animation_frame_changed)
	
	match  GAME_MANAGER.level:
		1:
			
			GAME_MANAGER.dialogue_manager.Put_Dialogue(
			GAME_MANAGER.dialogue_manager.load_dialogues_from_txt("res://Dialogues/Levels/Level 1/L1_Player_intro.txt"), 0.1)
			await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
			GAME_MANAGER.Reg.Mom_reg = true
		2:
			GAME_MANAGER.Reg.Rec1_reg = true
			
			GAME_MANAGER.dialogue_manager.Put_Dialogue(
			GAME_MANAGER.dialogue_manager.load_dialogues_from_txt("res://Dialogues/Levels/Level 2/L2_Player_intro.txt"), 0.1)
			GAME_MANAGER.regNoti.Show_Notification(2)
		3:
			GAME_MANAGER.Reg.Rec2_reg = true
			
			GAME_MANAGER.dialogue_manager.Put_Dialogue(
			GAME_MANAGER.dialogue_manager.load_dialogues_from_txt("res://Dialogues/Levels/Level 3/L3_Player_intro.txt"), 0.1)
			GAME_MANAGER.regNoti.Show_Notification(2)
		4:
			GAME_MANAGER.Reg.Rec3_reg = true
			
			GAME_MANAGER.dialogue_manager.Put_Dialogue(
			GAME_MANAGER.dialogue_manager.load_dialogues_from_txt("res://Dialogues/Levels/Level 4/L4_Player.txt"), 0.1)


func _process(delta):
	if not GAME_MANAGER.dialogue_manager.is_showing_dialogues and GAME_MANAGER.player_can_moove:
		
		if Input.is_action_pressed("player_picaxe_hit") and not is_mining: 
			start_mining()
			return
		
		if not is_mining:
			var direction = get_input()

			if direction.length() > 0:
				var target_speed = run_speed if is_running() else speed
				var target_acceleration = run_acceleration if is_running() else acceleration
				velocity = velocity.lerp(direction.normalized() * target_speed, target_acceleration)
				last_direction = direction.normalized()
				play_direction_animation(last_direction)
			else:
				velocity = velocity.lerp(Vector2.ZERO, friction)
				play_idle_animation()

			move_and_slide()
	else:
		play_idle_animation()
	
	if godots_mined == 1 and not has_tiktok:
		GAME_MANAGER.dialogue_manager.Put_Dialogue(
		GAME_MANAGER.dialogue_manager.load_dialogues_from_txt("res://Dialogues/Player Dialog/Tiktok.txt"), 0.1)
		await GAME_MANAGER.dialogue_manager.LargeDialogueFinished
		has_tiktok = true
		GAME_MANAGER.Tiktok_Canvas.start()

	
	if GAME_MANAGER.level == 3 and godots_mined == 2 and !lvl_3_mining_dialog:
		GAME_MANAGER.dialogue_manager.Put_Dialogue(
		GAME_MANAGER.dialogue_manager.load_dialogues_from_txt("res://Dialogues/Levels/Level 3/L3_Player_mining.txt"), 0.1)
		lvl_3_mining_dialog = true
	elif godots_mined == 5 and not mining_dialog:
		mining_dialog = true
		GAME_MANAGER.dialogue_manager.Put_Dialogue(
		GAME_MANAGER.dialogue_manager.load_dialogues_from_txt("res://Dialogues/Levels/Level 1/mining_dialog.txt"), 0.1)
		GAME_MANAGER.PLAYER_ICON = GAME_MANAGER.PLAYER_ICON_WORK
		GAME_MANAGER.reload_icons()

func start_mining():
	is_mining = true
	animated_sprite.play("mining")
	velocity = Vector2.ZERO


func _on_animation_frame_changed():
	if animated_sprite.animation == "mining" and animated_sprite.frame == 7:
		mining()


func mining():
	print("¡Minería activada!")
	if is_facing_right:
		collision_shape_2d_right.disabled = false
	else:
		collision_shape_2d_left.disabled = false
	
	await get_tree().create_timer(0.1).timeout
	
	is_mining = false
	collision_shape_2d_left.disabled = true
	collision_shape_2d_right.disabled = true
	


func get_input() -> Vector2:
	var input = Vector2()
	if Input.is_action_pressed("player_right"):
		input.x += 1
	if Input.is_action_pressed("player_left"):
		input.x -= 1
	if Input.is_action_pressed("player_down"):
		input.y += 1
	if Input.is_action_pressed("player_up"):
		input.y -= 1
	
	if Input.is_action_pressed("player_interact") and interactuable:
		interactuable.interact()
	
	if Input.is_action_just_pressed("Registro"):
		if reg_active:
			GAME_MANAGER.Reg.End()
			reg_active = false
		else:
			GAME_MANAGER.Reg.Start()
			reg_active = true
	
	return input


func play_direction_animation(direction: Vector2) -> void:
	direction = direction.normalized()
	var new_anim = ""
	var flip = false
	var is_run = is_running()

	if abs(direction.x) > 0.5 and abs(direction.y) <= 0.5:
		new_anim = "run" if is_run else "walk"
		flip = direction.x < 0
	elif direction.x > 0.5 and direction.y < -0.5:
		new_anim = "run-ne" if is_run else "walk-ne"
		flip = true
	elif direction.x < -0.5 and direction.y < -0.5:
		new_anim = "run-ne" if is_run else "walk-ne"
		flip = false
	elif direction.x > 0.5 and direction.y > 0.5:
		new_anim = "run-se" if is_run else "walk-se"
		flip = false
	elif direction.x < -0.5 and direction.y > 0.5:
		new_anim = "run-se" if is_run else "walk-se"
		flip = true
	elif direction.y < -0.5:
		new_anim = "run-n" if is_run else "walk-n"
		flip = false
	elif direction.y > 0.5:
		new_anim = "run-s" if is_run else "walk-s"
		flip = false

	if animated_sprite.animation != new_anim or !animated_sprite.is_playing():
		animated_sprite.play(new_anim)

	animated_sprite.flip_h = flip
	is_facing_right = not flip 
	current_anim = new_anim


func play_idle_animation():
	var idle_anim = ""
	var flip = false
	var dir = last_direction

	if abs(dir.x) > 0.5 and abs(dir.y) <= 0.5:
		idle_anim = "idle"
		flip = dir.x < 0
	elif dir.x > 0.5 and dir.y < -0.5:
		idle_anim = "idle-ne"
		flip = false
	elif dir.x < -0.5 and dir.y < -0.5:
		idle_anim = "idle-ne"
		flip = true
	elif dir.x > 0.5 and dir.y > 0.5:
		idle_anim = "idle-se"
		flip = false
	elif dir.x < -0.5 and dir.y > 0.5:
		idle_anim = "idle-se"
		flip = true
	elif dir.y < -0.5:
		idle_anim = "idle-n"
		flip = false
	elif dir.y > 0.5:
		idle_anim = "idle-s"
		flip = false
	else:
		idle_anim = "idle"

	if animated_sprite.animation != idle_anim or !animated_sprite.is_playing():
		animated_sprite.play(idle_anim)

	animated_sprite.flip_h = flip
	is_facing_right = not flip  
	current_anim = idle_anim


func is_running() -> bool:
	return true
#	return Input.is_action_pressed("player_run")
	

func give_exp():
	if GAME_MANAGER.Tiktok:
		godots_mined += 5
	else:
		godots_mined += 1
