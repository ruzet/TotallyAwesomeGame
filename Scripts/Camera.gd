extends Camera2D

const MinXSize = 100
const Margin = 200
const PositionSpeed = 3.4
const ZoomSpeed = 1.2
const WindowSize = Vector2(1920, 1080)

var CustomZoom = Vector2.ZERO
var CustomPosition = Vector2.ZERO
var CustomVariables = false

func _process(Delta: float) -> void:
	var Players = get_tree().get_nodes_in_group("Players")
	if CustomVariables:
		zoom = CustomZoom
		global_position = CustomPosition
		return
	if Players.is_empty(): return
	
	var FirstPosition = Players[0].global_position
	var MinX = FirstPosition.x
	var MaxX = FirstPosition.x
	var MinY = FirstPosition.y
	var MaxY = FirstPosition.y
	var TargetPosition = Vector2.ZERO
	var XSize: float
	var YSize: float
	var RequiredX: float
	var TargetX: float
	var TargetSize: Vector2
	
	for ActivePlayer: Player in Players:
		var PlayerPosition = ActivePlayer.global_position
		MinX = min(MinX, PlayerPosition.x)
		MaxX = max(MaxX, PlayerPosition.x)
		MinY = min(MinY, PlayerPosition.y)
		MaxY = max(MaxY, PlayerPosition.y)
		TargetPosition += PlayerPosition
		
	XSize = (MaxX - MinX) + Margin
	YSize = (MaxY - MinY) + Margin
	RequiredX = max(XSize, YSize * WindowSize.aspect())
	TargetX = clamp(RequiredX, MinXSize, WindowSize.x)
	TargetSize = Vector2(TargetX, TargetX / WindowSize.aspect())
	TargetPosition /= Players.size()
	global_position = global_position.lerp(TargetPosition, PositionSpeed * Delta)
	zoom = zoom.lerp(WindowSize / TargetSize, ZoomSpeed * Delta)
	
