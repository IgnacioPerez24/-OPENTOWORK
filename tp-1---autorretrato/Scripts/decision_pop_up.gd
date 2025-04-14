extends Control

@onready var title: Label = $PanelContainer/MarginContainer/VBoxContainer/Label
@onready var button_1: Button = $PanelContainer/MarginContainer/VBoxContainer/MarginContainer/HBoxContainer/Button
@onready var button_2: Button = $PanelContainer/MarginContainer/VBoxContainer/MarginContainer/HBoxContainer/Button2

var response : String = ""
var question_number : int = 0

func _ready() -> void:
	hide()
	GAME_MANAGER.decision_pop_up = self

func Show_Decision (decision_text : String, response_1 : String = "Si", response_2 : String = "No"):
	title.text = decision_text
	button_1.text = response_1
	button_2.text = response_2
	question_number += 1
	
	button_1.grab_focus()
	
	show()
	GAME_MANAGER.player_can_moove = false

func _on_yes_button_pressed() -> void:
	response = button_1.text
	_button_pressed()

func _on_no_button_2_pressed() -> void:
	response = button_2.text
	_button_pressed()

func _button_pressed():
	GAME_MANAGER.player_can_moove = true
	var output : String = "The response to question number " + str(question_number) + "| " + title.text + "' was '" + response + "'"
	GAME_MANAGER.decisions.append(output)
	print(output)
	hide()
	match question_number:
		1:
			pass
	
