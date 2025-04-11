extends Resource

class_name Dialogue

#https://docs.godotengine.org/en/stable/tutorials/ui/bbcode_in_richtextlabel.html
var image : Texture2D
@export_multiline var text : String
@export var Time_To_Out : float

@export_subgroup("Typing")

@export var Typing_Speed : float
@export var Typing_Active : bool = false

func _init(Text : String, time_to_out, imageP : Texture2D) -> void:
	text = Text
	Time_To_Out = time_to_out
	if imageP != null: image = imageP
