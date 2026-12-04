extends Node2D

func _ClearAllPowers(): for Power in get_children(): Power.queue_free()

func _ready() -> void:
	pass
