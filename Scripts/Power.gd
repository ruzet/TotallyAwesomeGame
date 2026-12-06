class_name Power
extends Node2D

var DespawnTime = 100.0
var TimeAlive = 0.0
var IconPath = "res://icon.svg"
var SpawningPosition: Vector2
var Lingering = false
var SpriteNode = Sprite2D.new()
var AreaNode = Area2D.new()
var CollisionNode = CollisionShape2D.new()
var CircleShape = CircleShape2D.new()

func _ready() -> void:
	SpriteNode.texture = load(IconPath if IconPath != "" else "res://icon.svg")
	SpriteNode.scale = Vector2(0.5, 0.5)
	CircleShape.radius = 30
	CollisionNode.shape = CircleShape
	AreaNode.add_child(CollisionNode)

	AreaNode.body_entered.connect(_PowerCollected)

	add_child(AreaNode)
	add_child(SpriteNode)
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

func _PowerCollected(Body: Player):
	if Body is not Player: return
	Body.CurrentPower = name
	queue_free()
	
# changing functions
func OnSpawn(): pass
func OnFrame(_Delta: float): pass
func OnDespawn(): pass
