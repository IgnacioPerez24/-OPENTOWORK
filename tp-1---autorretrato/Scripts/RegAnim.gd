extends AnimationPlayer 
class_name Notification

func _ready() -> void:
	GAME_MANAGER.regNoti = self

func Show_Notification(speed : float):
	
	if GAME_MANAGER.dialogue_manager.is_showing_dialogues:
		await GAME_MANAGER.dialogue_manager.LargeDialogueFinished or GAME_MANAGER.dialogue_manager.DialogueEnded
		play("reg_actualizado",-1,speed)
	else:
		play("reg_actualizado",-1,speed)
