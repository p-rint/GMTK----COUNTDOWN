extends Control

var lastPos : Vector2 = Vector2(0,0)
var lastAngle : float = 0.0

@onready var dirRect: ColorRect = $Direction
@onready var midRect: ColorRect = $Mid

var lastTang := 0.0
var turnAmount : float = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(dt: float) -> void:
	var center = get_viewport_rect().size/2
	var pos = get_viewport().get_mouse_position() - center
	var mouseDist = pos.distance_to(Vector2.ZERO)
	
	midRect.position = center
	var cross = lastPos.cross(pos)
	
	var tang = atan2(pos.y,pos.x)
	var delta = wrapf(tang - lastTang, -PI, PI)
	turnAmount += delta
	
	lastPos = pos
	
	dirRect.position = center + Vector2(cos(tang + PI/8), sin(tang + PI/8)) * mouseDist
	
	if delta != 0:
		print()
		print(delta)
		print(turnAmount)
	
	lastTang = tang
	
	
