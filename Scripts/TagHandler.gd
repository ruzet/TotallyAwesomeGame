extends Node2D

@onready var Camera: Camera2D = $"../Camera"
@onready var TagText: RichTextLabel = %TagText

const BlastStrength = 1500.0

func Tag(Receiver: Player, Giver: Player):
	print("Tag! Player " + str(Giver.PlayerID) + " tagged Player " + str(Receiver.PlayerID) + "!")
	var TagPoint = (Receiver.global_position + Giver.global_position) / 2
	var StartingPosition = Camera.global_position
	var StartingZoom = Camera.zoom
	Camera.CustomPosition = StartingPosition
	Camera.CustomZoom = StartingZoom
	Camera.CustomVariables = true
	Receiver.Hitstun = true
	Giver.Hitstun = true
	Giver.TagIFrameTimer = 999
	
	TagText.global_position = Vector2(-1400, 185)
	
	var StartTween = create_tween()
	StartTween.set_trans(Tween.TRANS_QUINT)
	StartTween.set_ease(Tween.EASE_OUT)
	StartTween.set_parallel(true)
	StartTween.tween_property(Camera, "CustomPosition", TagPoint, 2)
	StartTween.tween_property(Camera, "CustomZoom", Vector2(5, 5), 2)
	StartTween.tween_property(TagText, "global_position", Vector2(280, 185), 2)
	StartTween.play()
	
	await get_tree().create_timer(2).timeout
	
	Receiver.Tagged = true
	Giver.Tagged = false
	
	var EndTween = create_tween()
	EndTween.set_trans(Tween.TRANS_QUINT)
	EndTween.set_ease(Tween.EASE_IN)
	EndTween.set_parallel(true)
	EndTween.tween_property(Camera, "CustomPosition", StartingPosition, 2)
	EndTween.tween_property(Camera, "CustomZoom", StartingZoom, 2)
	EndTween.tween_property(TagText, "global_position", Vector2(2500, 185), 2)
	EndTween.play()
	
	await get_tree().create_timer(2).timeout
	
	var GiverBlastForce = (Giver.global_position - TagPoint).normalized() * BlastStrength
	var ReceiverBlastForce = (Receiver.global_position - TagPoint).normalized() * BlastStrength
	
	Giver.velocity.x = GiverBlastForce.x
	Giver.velocity.y = GiverBlastForce.y
	Giver.TagIFrameTimer = 3
	Giver.KnockbackTimer = 0.5
	Giver.Hitstun = false
	Receiver.velocity.x = ReceiverBlastForce.x
	Receiver.velocity.y = ReceiverBlastForce.y
	Receiver.KnockbackTimer = 0.5
	Receiver.Hitstun = false
	Camera.CustomVariables = false
