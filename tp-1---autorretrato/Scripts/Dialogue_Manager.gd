extends Control

#https://docs.godotengine.org/en/stable/tutorials/ui/bbcode_in_richtextlabel.html
class_name Dialogue_Manager

var rnd : RandomNumberGenerator = RandomNumberGenerator.new()

@onready var rich_text_label: RichTextLabel = $HBoxContainer/PanelContainer/MarginContainer/RichTextLabel
@onready var h_box_container: HBoxContainer = $HBoxContainer
@onready var texture_rect: TextureRect = $HBoxContainer/TextureRect

var OnDialogue : bool = false

signal LargeDialogueFinished
signal OneDialogueFinished

#IMAGENES DIALOGOS
var fairy_texture : Texture2D = preload("res://icon.svg")
var girl_texture : Texture2D = preload("res://icon.svg")
var final_girl_texture : Texture2D = preload("res://icon.svg")
var cat_texture : Texture2D = preload("res://icon.svg")
var mom_texture : Texture2D = preload("res://icon.svg")

func _ready() -> void:
	h_box_container.hide()
	rich_text_label.visible_characters = 1
	GAME_MANAGER.dialogue_manager = self
func _process(delta: float) -> void:
	pass
	
func Put_Dialogue(dialogues: Array[Dialogue], time_in : float):
	if dialogues and !OnDialogue:
		await get_tree().create_timer(time_in).timeout
		OnDialogue = true
		for dialogue in dialogues:
			rich_text_label.text = dialogue.text
			#rich_text_label.visible_characters = 1000
			h_box_container.show()
			if dialogue.text == "": h_box_container.hide()
			if dialogue.image != null:
				texture_rect.texture = dialogue.image
				texture_rect.show()
			else: texture_rect.hide()
			
			var tween : Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
			if dialogue.Typing_Active:
				tween.tween_property(rich_text_label,"visible_ratio",1,dialogue.Time_To_Out/dialogue.Typing_Speed)
			else: 
				rich_text_label.visible_ratio = 1
				
			await get_tree().create_timer(dialogue.Time_To_Out).timeout
			OneDialogueFinished.emit()
		h_box_container.hide()
		OnDialogue = false
		LargeDialogueFinished.emit()	
func Put_One_Dialogue(dialogue: Dialogue, time_in : float):
	if dialogue != null and !OnDialogue:
		await get_tree().create_timer(time_in).timeout
		OnDialogue = true
		rich_text_label.text = dialogue.text
		h_box_container.show()
		if dialogue.text == "": h_box_container.hide()
		var tween : Tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
		if dialogue.Typing_Active:
			tween.tween_property(rich_text_label,"visible_ratio",1,dialogue.Time_To_Out/dialogue.Typing_Speed)
		else: 
			rich_text_label.visible_ratio = 1
		await get_tree().create_timer(dialogue.Time_To_Out).timeout
		OnDialogue = false
		OneDialogueFinished.emit()
		h_box_container.hide()
func Put_Random_Dialogue(large_dialogues : Array,time_in : float):
	randomize()
	var n : int = rnd.randi_range(0,large_dialogues.size()-1)
	Put_Dialogue(large_dialogues[n],time_in)
func Put_One_Random_Dialogue(dialogues: Array[Dialogue],time_in : float):
	randomize()
	var n : int = rnd.randi_range(0,dialogues.size()-1)
	Put_One_Dialogue(dialogues[n],time_in)	

### BBCode Help
#BOLD [b]{text}[/b]
#ITALIC [i]{text}[/i]
#UNDERLINED [u]{text}[/u]
#TACHADO[s]{text}[/s]
#[color={code/name}]{text}[/color]
#[wave amp=50.0 freq=5.0 connected=1]{text}[/wave]
#[tornado radius=10.0 freq=1.0 connected=1]{text}[/tornado]
#[shake rate=20.0 level=5 connected=1]{text}[/shake]
#[fade start=4 length=14]{text}[/fade]
#[rainbow freq=1.0 sat=0.8 val=0.8]{text}[/rainbow]
