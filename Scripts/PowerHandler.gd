extends Node2D

const Powers: Dictionary = {"SuperJump": preload("res://Scripts/Powers/SuperJump.gd")}

func _ClearAllPowers(): for CurrentPower in get_children(): CurrentPower.queue_free()
func SpawnPower(SpawnedPower: String, Position: Vector2):
	if !Powers.has(SpawnedPower): get_tree().quit()
	var PowerScript: Script = Powers[SpawnedPower]
	var NewPower: Power = PowerScript.new()
	
	NewPower.SpawningPosition = Position
	NewPower.name = SpawnedPower
	add_child(NewPower)
	return NewPower

func _ready() -> void:
	SpawnPower("SuperJump", Vector2(900, 800))
