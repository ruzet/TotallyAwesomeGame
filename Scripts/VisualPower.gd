class_name VisualPower
extends Node2D

var DespawnTime = 100.0
var TimeAlive = 0.0
var SpawningPosition: Vector2
var SpriteNode = Sprite2D.new()
var AreaNode = Area2D.new()
var CollisionNode = CollisionShape2D.new()
var CircleShape = CircleShape2D.new()

func _ready() -> void:
	var PowerScript = load("res://Scripts/Powers/" + name + ".gd").new()
	SpriteNode.texture = load(PowerScript.IconPath if PowerScript.IconPath != "" else "res://icon.svg")
	SpriteNode.scale = Vector2(0.5, 0.5)
	CircleShape.radius = 30
	CollisionNode.shape = CircleShape
	CollisionNode.scale = Vector2(1.3, 1.3)
	AreaNode.add_child(CollisionNode)
	AreaNode.body_entered.connect(_PowerCollected)

	add_child(AreaNode)
	add_child(SpriteNode)
	global_position = SpawningPosition
	
func _process(Delta: float) -> void:
	global_position.y = SpawningPosition.y - (sin(TimeAlive) * 10)
	TimeAlive += Delta
	if TimeAlive > DespawnTime:
		queue_free()
		return

func _PowerCollected(Body: Player):
	if Body is not Player: return
	if Body.CurrentPower != "": return
	Body.CurrentPower = name
	queue_free()
