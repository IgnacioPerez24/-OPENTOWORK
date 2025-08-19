extends Node2D

@onready var name_button: Button = $CanvasLayer/Panel/Button
@onready var line_edit: LineEdit = $CanvasLayer/Panel/LineEdit
@onready var label_name: RichTextLabel = $CanvasLayer/Panel2/Name
@onready var animation_player: AnimationPlayer = $CanvasLayer/AnimationPlayer

func  _ready() -> void:
	$CanvasLayer/Panel.show()
	GAME_MANAGER.toggle_mouse(true)

func _on_jugar_pressed() -> void:
	GAME_MANAGER.player_name = $CanvasLayer/Panel/LineEdit.text
	GAME_MANAGER.toggle_mouse(true)
	GAME_MANAGER.change_scene(GAME_MANAGER.LEVEL_1)

func _process(delta: float) -> void:
	if line_edit.text == "" and name_button.disabled == false:
		name_button.disabled = true
	else : 
		name_button.disabled = false

func _on_salir_pressed() -> void:
	get_tree().free()

func _on_name_button_pressed() -> void:
	label_name.text = line_edit.text
	animation_player.play("Start")


func _on_si_mouse_entered() -> void:
	GAME_MANAGER.toggle_mouse(false)


func _on_si_mouse_exited() -> void:
	GAME_MANAGER.toggle_mouse(true)
