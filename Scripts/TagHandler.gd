extends Node2D

@onready var Camera = $"../Camera"

func Tag(Receiver: Player, Giver: Player):
	print("Tag! Player " + str(Giver.PlayerID) + " tagged Player " + str(Receiver.PlayerID) + "!")
	var StartingPosition = Camera.global_position
	var StartingZoom = Camera.zoom
	Camera.CustomPosition = StartingPosition
	Camera.CustomZoom = StartingZoom
	Camera.CustomVariables = true
	Receiver.Hitstun = true
	Giver.Hitstun = true
	Giver.TagIFrameTimer = 999
	
	var StartTween = create_tween()
	StartTween.set_trans(Tween.TRANS_QUAD)
	StartTween.set_ease(Tween.EASE_OUT)
	StartTween.set_parallel(true)
	StartTween.tween_property(Camera, "CustomPosition", (Receiver.global_position + Giver.global_position) / 2, 1)
	StartTween.tween_property(Camera, "CustomZoom", Vector2(5, 5), 1)
	StartTween.play()
