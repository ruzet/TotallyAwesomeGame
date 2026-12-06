extends Power

func _init() -> void:
	IconPath = "res://Assets/SuperJump.png"
	Lingering = false

func OnSpawn(User: Player):
	User.JustJumped = true
	User.velocity.y = -1500
	await User.get_tree().create_timer(0.1).timeout
	User.JustJumped = false

func OnFrame(_User: Player, _Delta: float): pass
func OnDespawn(_User: Player): pass
