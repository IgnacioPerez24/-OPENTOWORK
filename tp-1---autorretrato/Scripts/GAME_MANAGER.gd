extends Node

var DIALOGUE_MANAGER = preload("res://Scenes/DialogueManager.tscn")

var dialogue_manager : Dialogue_Manager
var decision_pop_up 
var decisions : Array[String] = []
var player_can_moove : bool = true

func _ready() -> void:
	pass
