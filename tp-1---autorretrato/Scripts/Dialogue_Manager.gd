extends Control

class_name Dialogue_Manager

var rnd : RandomNumberGenerator = RandomNumberGenerator.new()

@onready var rich_text_label: RichTextLabel = $HBoxContainer/PanelContainer/MarginContainer/HBoxContainer/RichTextLabel
@onready var h_box_container: HBoxContainer = $HBoxContainer
@onready var texture_rect: TextureRect = $HBoxContainer/TextureRect
@onready var confirm_texture: TextureRect = $"HBoxContainer/PanelContainer/MarginContainer/HBoxContainer/Confirm Texture"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

var OnDialogue : bool = false
var DialogueEnded : bool = false
var is_typing: bool = false
var skip_typing: bool = false
var is_showing_dialogues: bool = false

signal LargeDialogueFinished
signal OneDialogueFinished

func _ready() -> void:
	h_box_container.hide()
	rich_text_label.visible_characters = 1
	GAME_MANAGER.dialogue_manager = self
	animation_player.play("Confirm texture idle")

func _process(delta: float) -> void: 
	pass
	
func Put_Dialogue(dialogues: Array[Dialogue], time_in: float):
	if dialogues and not OnDialogue:
		is_showing_dialogues = true
		await get_tree().create_timer(time_in).timeout
		OnDialogue = true

		for dialogue in dialogues:
			DialogueEnded = false
			skip_typing = false
			is_typing = false
			confirm_texture.hide()  

			rich_text_label.text = dialogue.text
			rich_text_label.visible_ratio = 0
			h_box_container.show()

			if dialogue.text == "":
				h_box_container.hide()

			if dialogue.image != null:
				texture_rect.texture = dialogue.image
				texture_rect.show()
			else:
				texture_rect.hide()

			if dialogue.Typing_Active:
				is_typing = true
				audio.play()
				var tween := create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
				tween.tween_property(rich_text_label, "visible_ratio", 1, dialogue.Time_To_Out / dialogue.Typing_Speed)

				while tween.is_running():
					if skip_typing:
						tween.kill()
						rich_text_label.visible_ratio = 1
						break
					await get_tree().process_frame
				is_typing = false
				audio.stop()
			else:
				rich_text_label.visible_ratio = 1

			confirm_texture.show()  

			DialogueEnded = true
			while DialogueEnded:
				await get_tree().process_frame

			confirm_texture.hide()  
			OneDialogueFinished.emit()

		h_box_container.hide()
		OnDialogue = false
		is_showing_dialogues = false
		LargeDialogueFinished.emit()


func Put_One_Dialogue(dialogue: Dialogue, time_in: float) -> void:
	if dialogue != null and not OnDialogue:
		is_showing_dialogues = true
		await get_tree().create_timer(time_in).timeout
		OnDialogue = true
		DialogueEnded = false
		skip_typing = false
		is_typing = false
		confirm_texture.hide() 

		rich_text_label.text = dialogue.text
		rich_text_label.visible_ratio = 0
		h_box_container.show()

		if dialogue.text == "":
			h_box_container.hide()

		if dialogue.image != null:
			texture_rect.texture = dialogue.image
			texture_rect.show()
		else:
			texture_rect.hide()

		if dialogue.Typing_Active:
			is_typing = true
			var tween := create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
			tween.tween_property(rich_text_label, "visible_ratio", 1, dialogue.Time_To_Out / dialogue.Typing_Speed)

			while tween.is_running():
				if skip_typing:
					tween.kill()
					rich_text_label.visible_ratio = 1
					break
				await get_tree().process_frame
			is_typing = false
		else:
			rich_text_label.visible_ratio = 1

		confirm_texture.show() 
		DialogueEnded = true
		is_showing_dialogues = false
func Put_Random_Dialogue(large_dialogues : Array,time_in : float):
	randomize()
	var n : int = rnd.randi_range(0,large_dialogues.size()-1)
	Put_Dialogue(large_dialogues[n],time_in)
func Put_One_Random_Dialogue(dialogues: Array[Dialogue],time_in : float):
	randomize()
	var n : int = rnd.randi_range(0,dialogues.size()-1)
	Put_One_Dialogue(dialogues[n],time_in)

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept") and OnDialogue:
		if is_typing:
			skip_typing = true
		elif DialogueEnded:
			DialogueEnded = false  

func load_dialogues_from_txt(path: String) -> Array[Dialogue]:
	var dialogues: Array[Dialogue] = []
	var file := FileAccess.open(path, FileAccess.READ)
	
	if file == null:
		push_error("No se pudo abrir el archivo de diálogo: " + path)
		return dialogues

	while not file.eof_reached():
		var line := file.get_line().strip_edges()
		if line == "" or ":" not in line:
			continue
		
		var parts := line.split(":", false, 2)
		if parts.size() < 2:
			continue
		
		var speaker := parts[0].strip_edges().to_lower()
		var text := parts[1].strip_edges()

		text = text.replace("[name]", GAME_MANAGER.player_name)

		var icon = null
		if GAME_MANAGER.ICONS.has(speaker):
			icon = GAME_MANAGER.ICONS[speaker]

		dialogues.append(Dialogue.new(icon, text))
	
	return dialogues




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
