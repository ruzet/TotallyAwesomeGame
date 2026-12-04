class_name Power
extends Node2D

var DespawnTime = 3.0
var TimeAlive = 0.0
var IconPath = ""
var SpawningPosition: Vector2
var Lingering = false
var ImageNode = TextureRect.new()

func _ready() -> void:
	ImageNode.texture = load(IconPath)
	global_position = SpawningPosition
	OnSpawn()
	
func _process(Delta: float) -> void:
	global_position.y += sin(Delta)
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
