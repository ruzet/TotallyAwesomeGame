class_name Power
extends Node2D

var DespawnTime = 100.0
var TimeAlive = 0.0
var IconPath = "res://icon.svg"
var SpawningPosition: Vector2
var Lingering = false
var ImageNode = TextureRect.new()

func _ready() -> void:
	if IconPath != "": ImageNode.texture = load(IconPath)
	ImageNode.size = Vector2(10, 10)
	add_child(ImageNode)
	global_position = SpawningPosition
	OnSpawn()
	
func _process(Delta: float) -> void:
	global_position.y = SpawningPosition.y - (sin(TimeAlive) * 10)
	TimeAlive += Delta
	if TimeAlive > DespawnTime:
		queue_free()
		return
	if !Lingering: return
	OnFrame(Delta)
	
# changing functions
func OnSpawn(): pass
func OnFrame(Delta: float): pass
func OnDespawn(): pass
