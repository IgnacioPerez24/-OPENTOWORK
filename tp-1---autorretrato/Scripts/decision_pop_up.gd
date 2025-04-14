extends Control

@onready var title: Label = $PanelContainer/MarginContainer/VBoxContainer/Label
var response : String = ""

func _ready() -> void:
	hide()

func Show_Decision (decision_text : String = ""):
	title.text = decision_text
	show()


func _on_yes_button_pressed() -> void:
	response = "Si"
	print("The response to question '" + title.text + "' was '" + response + "'")
	await get_tree().create_timer(1).timeout
	hide()


func _on_no_button_2_pressed() -> void:
	response = "No"
	print("The response to question '" + title.text + "' was '" + response + "'")
	await get_tree().create_timer(1).timeout
	hide()
