@abstract class_name Power
extends Node2D

@export var IconPath = "res://icon.svg"
@export var Lingering = false

@abstract func OnSpawn(User: Player)
@abstract func OnFrame(User: Player, Delta: float)
@abstract func OnDespawn(User: Player)
