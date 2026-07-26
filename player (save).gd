extends CharacterBody3D

var direction : Vector3
var input_dir : Vector2
var SPEED = 15.0
const JUMP_VELOCITY = 5

@onready var camPiv = $CamPivot
@onready var cam: Camera3D = $CamPivot/Camera3D

@onready var model = $Character
@onready var mesh: MeshInstance3D = $Character/MeshInstance3D

@onready var clocks: Node3D = $"../ClockTurners"


var dt : float
var targetRot = 0

var camForw : Vector3

@onready var animPlr: AnimationPlayer = $AnimationPlayer

@onready var main: Node3D = $".."

@onready var targetEnemy: CharacterBody3D = $"../Enemy"

var turningEnemy = false
var turningClock = false


func flatten(vector: Vector3) -> Vector3:
	return Vector3( vector.x, 0, vector.z)

func move() -> void:
	direction = flatten($CamPivot.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	model.rotation.y = lerp_angle(model.rotation.y, targetRot, dt * 12)
	if direction:
		velocity.x = lerp(velocity.x, direction.x * SPEED, dt * 8)
		velocity.z = lerp(velocity.z, direction.z * SPEED, dt * 8)
		targetRot = atan2(-direction.x, -direction.z)
	else:
		if is_on_floor():
			velocity = lerp(velocity, Vector3.ZERO + Vector3(0,velocity.y,0), 12 * dt)
	

func _physics_process(delta: float) -> void:
	dt = delta
	camForw = flatten($CamPivot.basis.z)
	addGravity()
	runInputs()
	
	move()
	move_and_slide()
	
	if turningEnemy:
		turnEnemyClock()
	
	if turningClock:
		turnClock()
	#print(cam.unproject_position($"../Enemy".position))
	
	
func addGravity() -> void:
	if not is_on_floor():
		velocity += get_gravity() * dt
	
func jump() -> void:
	velocity.y = JUMP_VELOCITY



func runInputs() -> void:
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		jump()
	
	input_dir = Input.get_vector("Left", "Right", "Up", "Down")
	
	if Input.is_action_just_pressed("TurnEnemy"):
		if not turningEnemy:
			startTurningEnemyClock()
	if Input.is_action_just_released("TurnEnemy"):
		if turningEnemy:
			stopTurningEnemyClock()
	
	if Input.is_action_just_pressed("SelectClock"):
		if not turningClock:
			selectClock()
	if Input.is_action_just_released("SelectClock"):
		if turningClock:
			stopTurningClock()
	

var turnAmount = 0.0
var lastTangent := 0.0

var cam_DefaultPos = Vector3(0, 2, 5)
var cam_EnemyTurningPos = Vector3(1, 1.5, 4)

var targetClock : MeshInstance3D

func startTurningEnemyClock():
	print("start")
	camPiv.startPos = cam_EnemyTurningPos
	
	turnAmount = 0.0
	lastTangent = 5.0 #Just to make it obvious that it hasn't been set yet
	turningEnemy = true
	$"../Mid".visible = true


func stopTurningEnemyClock():
	camPiv.startPos = cam_DefaultPos
	turningEnemy = false
	$"../Mid".visible = false


func turnEnemyClock():
	
	if targetEnemy:
		var center = cam.unproject_position(targetEnemy.position)
		var pos = get_viewport().get_mouse_position() - center
		var mouseDist = pos.distance_to(Vector2.ZERO)
		
		var tangent = atan2(pos.y,pos.x)
		if (lastTangent == 5.0): lastTangent = tangent
		var delta = wrapf(tangent - lastTangent, -PI, PI)
		turnAmount += delta
		
		if delta != 0:
			print()
			print(delta)
			targetEnemy.subtractTime(delta)
			
			print(turnAmount)
		#midRect.position = center ##YOU CAN PUT A GUI THAT HIGHLIGHTS ENEMY
		
		lastTangent = tangent
	else:
		stopTurningEnemyClock()




func startTurningClock():
	print("start")
	#camPiv.startPos = cam_EnemyTurningPos
	
	turnAmount = 0.0
	lastTangent = 5.0 #Just to make it obvious that it hasn't been set yet
	turningClock = true
	$"../Mid".visible = true


func stopTurningClock():
	#camPiv.startPos = cam_DefaultPos
	turningClock = false
	$"../Mid".visible = false

func turnClock():
	#var center = get_viewport().get_visible_rect().size/2.0
	#var pos = get_viewport().get_mouse_position() - center
	#var mouseDist = pos.distance_to(Vector2.ZERO)
	
	if targetClock == null:#Make sure no error
		stopTurningClock()
		return 
		
	if targetClock.active: #If it's still active
		var center = cam.unproject_position(targetClock.position)
		var pos = get_viewport().get_mouse_position() - center
		var mouseDist = pos.distance_to(Vector2.ZERO)
		
		$"../CanvasLayer/ColorRect".position = center
		
		var tangent = atan2(pos.y,pos.x)
		if (lastTangent == 5.0): 
			lastTangent = tangent
		var delta = wrapf(tangent - lastTangent, -PI, PI)
		turnAmount += delta
		lastTangent = tangent
		
		if delta != 0:
			print()
			print(tangent-lastTangent)
			targetClock.addPercent(delta)
			
			print(targetClock.percent)
		#midRect.position = center ##YOU CAN PUT A GUI THAT HIGHLIGHTS ENEMY
		
	else:
		stopTurningClock()


func selectClock() -> MeshInstance3D:
	var choice : MeshInstance3D
	var choiceDot := 0.0
	for clock : MeshInstance3D in clocks.get_children():
		if clock.active and position.distance_to(clock.position) < 10:
			var dirTo = (global_position - clock.position).normalized()
			var dot = dirTo.dot(camForw)
			
			
			if dot >= .7:
				print(dot)
				if dot > choiceDot:
					choice = clock
					choiceDot = dot
	if clocks.get_children().size() > 0 and choice:
		targetClock = choice
		print(targetClock.name)
		startTurningClock()
		return choice
	else:
		return null
	
