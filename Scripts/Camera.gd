extends Camera2D

const MinXSize = 500
const Margin = 200
const PositionSpeed = 2
const ZoomSpeed = 0.7
const WindowSize = Vector2(1920, 1080)

func _process(Delta: float) -> void:
	var Players := get_tree().get_nodes_in_group("Players")
	if Players.is_empty(): return
	var RightestX: float
	var LeftestX: float
	var UppestY: float
	var DownestY: float
	var TargetPosition = Vector2.ZERO
	var TargetSize = Vector2(1920, 1080)
	
	for ActivePlayer: Player in Players:
		var PlayerPosition = ActivePlayer.global_position
		RightestX = max(PlayerPosition.x, RightestX)
		LeftestX = min(PlayerPosition.x, LeftestX)
		UppestY = max(PlayerPosition.y, UppestY)
		DownestY = min(PlayerPosition.y, DownestY)
		TargetPosition += PlayerPosition
	TargetSize.x = max(abs(RightestX - LeftestX) * SizeScale, MinXSize)
	TargetSize.x = min(TargetSize.x, WindowSize.x)
	TargetSize.y = TargetSize.x / WindowSize.aspect()
	TargetPosition /= Players.size()
	global_position = global_position.lerp(TargetPosition, PositionSpeed * Delta)
	zoom = zoom.lerp(WindowSize / TargetSize, ZoomSpeed * Delta)
	
