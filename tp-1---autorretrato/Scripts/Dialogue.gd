extends Resource

class_name Dialogue

#https://docs.godotengine.org/en/stable/tutorials/ui/bbcode_in_richtextlabel.html
var image : Texture2D
@export_multiline var text : String
@export var Time_To_Out : float

@export_subgroup("Typing")

@export var Typing_Speed : float
@export var Typing_Active : bool = false

func _init(imageP : Texture2D, Text : String, time_to_out: float = 3 , letter_per_letter_type : bool = true, typing_speed : float = 5.0) -> void:
	text = Text
	Time_To_Out = time_to_out
	if imageP != null: image = imageP
	if letter_per_letter_type :
		Typing_Active = true
	Typing_Speed = typing_speed
