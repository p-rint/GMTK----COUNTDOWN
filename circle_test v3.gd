extends Control

var lastPos : Vector2 = Vector2(0,0)
var lastDir : Vector2 = Vector2(0,0)

var lastAngle : float = 0.0

@onready var dirRect: ColorRect = $Direction
@onready var midRect: ColorRect = $Mid

var lastTang := 0.0
var turnAmount : float = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(dt: float) -> void:
	var center = get_viewport_rect().size/2
	var pos = get_viewport().get_mouse_position() - center
	var dir = pos.normalized()
	var mouseDist = pos.distance_to(Vector2.ZERO)
	midRect.position = center
	
	
	var delta = lastDir.angle_to(dir)
	turnAmount += delta
	
	lastPos = pos
	lastDir = dir
	
	
	if delta != 0.0:
		print()
		print(delta)
		print(turnAmount)
	
	
	#lastTang = tang
	
	
	
