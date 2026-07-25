extends CharacterBody3D

var direction : Vector3
var SPEED = 2.0
const JUMP_VELOCITY = 5

@onready var model = $Character
@onready var mesh: MeshInstance3D = $Character/MeshInstance3D

@onready var player: CharacterBody3D = $"../Player"

var dt : float
var targetRot = 0
var toPlr : Vector3

@onready var main: Node3D = $".."
@onready var animPlr: AnimationPlayer = $AnimationPlayer

@onready var timer: ColorRect = $Timer/SubViewport/Timer/Timer


func flatten(vector: Vector3) -> Vector3:
	return Vector3( vector.x, 0, vector.z)

func move() -> void:
	direction = flatten(toPlr).normalized()
	model.rotation.y = lerp_angle(model.rotation.y, targetRot, dt * 12)
	if direction:
		velocity.x = lerp(velocity.x, direction.x * SPEED, dt * 8)
		velocity.z = lerp(velocity.z, direction.z * SPEED, dt * 8)
		targetRot = atan2(-direction.x, -direction.z)
	else:
		if is_on_floor():
			velocity = lerp(velocity, Vector3.ZERO + Vector3(0,velocity.y,0), 8 * dt)
	

func _physics_process(delta: float) -> void:
	dt = delta
	
	toPlr = (player.position - position)
	addGravity()
	
	move()
	move_and_slide()
	
	if getTime() < 0:
		queue_free()
	

func addGravity() -> void:
	if not is_on_floor():
		velocity += get_gravity() * dt
	
func jump() -> void:
	velocity.y = JUMP_VELOCITY


func runTimer():
	pass
	

func getTime() -> float:
	return timer.timeLeft

func subtractTime(t : float):
	timer.timeLeft -= t
