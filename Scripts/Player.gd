class_name Player
extends CharacterBody2D

@export var PlayerID = 1
@export var Tagged = true
@export var TagIFrames = false

@onready var TagHandler = $"../TagHandler"

const RegularSpeed = 300.0
const TaggedSpeed = 350.0
const RegularTurnMult = 5
const TaggedTurnMult = 999

const JumpPower = 800.0
const Gravity = 1200.0
const RegularCoyoteTime = 0.2
const TaggedCoyoteTime = 0.4

const RegularAccel = 1000.0
const RegularDecel = 350.0
const TaggedAccel = 9999.0
const TaggedDecel = 9999.0

var Direction = Vector2.ZERO
var CurrentPower = ""
var LastPower = ""
var CoyoteTimer = 0.0
var TagIFrameTimer = 0.0
var KnockbackTimer = 0.0
var Knockback = false
var JustJumped = false
var LastOnGround = false
var Hitstun = false

func _RotateBasedOnGround():
	if is_on_floor():
		if JustJumped: return
		if get_floor_angle() > floor_max_angle: return
		var FloorAngle = get_floor_angle()
		rotation = FloorAngle
	else: rotation = 0
	
func _UpdatePowerIndicator():
	LastPower = CurrentPower
	if CurrentPower == "":
		$"PowerIndicator".visible = false
		return
	var PowerScript: Power = load("res://Scripts/Powers/" + CurrentPower + ".gd").new()
	$"PowerIndicator".texture = load(PowerScript.IconPath)
	$"PowerIndicator".visible = true

func _input(Event: InputEvent) -> void:
	if Event.is_action_pressed("P" + str(PlayerID) + "Up") && (is_on_floor() || CoyoteTimer > 0) && !JustJumped:
		JustJumped = true
		velocity.y = -JumpPower
		await get_tree().create_timer(0.1).timeout
		JustJumped = false
	if Event.is_action_pressed("P" + str(PlayerID) + "Down"):
		if CurrentPower == "": return
		var PowerScript = load("res://Scripts/Powers/" + CurrentPower + ".gd").new()
		PowerScript.OnSpawn(self)
		CurrentPower = ""

func _physics_process(Delta: float) -> void:
	if LastPower != CurrentPower: _UpdatePowerIndicator()
	if Hitstun: return
	var ChosenSpeed = TaggedSpeed if Tagged else RegularSpeed
	var ChosenAccel = TaggedAccel if Tagged else RegularAccel
	var ChosenDecel = TaggedDecel if Tagged else RegularDecel
	var ChosenTurnMult = TaggedTurnMult if Tagged else RegularTurnMult
	var ChosenCoyoteTime = TaggedCoyoteTime if Tagged else RegularCoyoteTime
	if CoyoteTimer > 0: CoyoteTimer -= Delta
	if TagIFrameTimer > 0: TagIFrameTimer -= Delta
	if KnockbackTimer > 0: KnockbackTimer -= Delta
	TagIFrames = TagIFrameTimer > 0
	Knockback = KnockbackTimer > 0
	$"TagIndicator".visible = Tagged
	
	Direction = Input.get_vector(
		"P" + str(PlayerID) + "Left",
		"P" + str(PlayerID) + "Right",
		"P" + str(PlayerID) + "Up",
		"P" + str(PlayerID) + "Down")
		
	if !is_on_floor() && LastOnGround == true && !JustJumped: CoyoteTimer = ChosenCoyoteTime
	if Direction.x != 0:
		if sign(velocity.x) != sign(Direction.x): ChosenAccel *= ChosenTurnMult
		if is_on_floor(): ChosenTurnMult /= 5.0
		velocity.x = move_toward(velocity.x, Direction.x * ChosenSpeed, ChosenAccel * Delta)
	else: velocity.x = move_toward(velocity.x, 0.0, ChosenDecel * Delta)
	
	if is_on_floor():
		if !JustJumped && !Knockback: velocity.y = 0.0
	else: velocity.y += (Gravity * (1.5 if velocity.y < 0.0 else 1.0)) * Delta
	velocity = Vector2(velocity.x, velocity.y)
	LastOnGround = is_on_floor()
	var PreMoveVelocity = velocity
	move_and_slide()
	_RotateBasedOnGround()
	
	for i in get_slide_collision_count():
		var Collider = get_slide_collision(i).get_collider()
		var Normal = get_slide_collision(i).get_normal()
		if Tagged && Collider is Player && !Collider.TagIFrames: TagHandler.Tag(Collider, self)
		if Knockback && Collider is not Player && PreMoveVelocity.dot(Normal) <= 0: 
			velocity = PreMoveVelocity.bounce(Normal)
			break
