extends Node2D

func _ClearAllPowers(): for CurrentPower in get_children(): CurrentPower.queue_free()
func SpawnPower(SpawnedPower: String, Position: Vector2):
	var NewVisualPower: VisualPower = VisualPower.new()
	
	NewVisualPower.SpawningPosition = Position
	NewVisualPower.name = SpawnedPower
	add_child(NewVisualPower)
	return NewVisualPower

func _ready() -> void:
	SpawnPower("SuperJump", Vector2(900, 800))
