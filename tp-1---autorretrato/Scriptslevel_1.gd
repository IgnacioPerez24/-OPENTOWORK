extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var godot: Node2D = $Godot
@onready var godot_2: Node2D = $Godot2
@onready var godot_3: Node2D = $Godot3
@onready var godot_4: Node2D = $Godot4
@onready var godot_5: Node2D = $Godot5
@onready var npc: NPC = $Npc


func _ready() -> void:
	animation_player.play("Scene_in")
	
	if GAME_MANAGER.level == 4:
		godot.hide()
		godot_2.hide()
		godot_3.hide()
		godot_4.hide()
		godot_5.hide()
		npc.hide()
