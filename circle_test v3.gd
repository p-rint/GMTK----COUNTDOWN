extends Control

var lastPos : Vector2 = Vector2(0,0)
var lastDir : Vector2 = Vector2.INF

@onready var dirRect: ColorRect = $Direction
@onready var midRect: ColorRect = $Mid

var lastTang := 0.0
var turnAmount : float = 0.0

var brightnessLerp := 0.0
var cycles = 0
@onready var cyclesLabel: Label = $Cycles

@onready var background: ColorRect = $Background

# Called when the node enters the scene tree for the first time.

@onready var progressBar: TextureProgressBar = $CenterContainer/TextureProgressBar

var multiplier = 1.0

var timeLeft = 32
@onready var TimerLabel: Label = $CenterContainer/Timer


func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(dt: float) -> void:
	var center = get_viewport_rect().size/2
	var pos = get_viewport().get_mouse_position() - center
	var dir = pos.normalized()
	var mouseDist = pos.distance_to(Vector2.ZERO)
	midRect.position = center
	
	if (lastDir == Vector2.INF): lastDir = dir
	var delta = lastDir.angle_to(dir)
	turnAmount += delta * multiplier
	
	lastPos = pos
	lastDir = dir
	
	if delta != 0.0:
		print()
		print(delta)
		print(turnAmount)
	
	
	$progress.text = str(progressBar.value) + "  /  " + str(progressBar.max_value)
	
	#lastTang = tang
	progressBar.value = lerpf(progressBar.value, turnAmount, dt * 8)
	brightnessLerp = lerp(brightnessLerp, turnAmount/progressBar.max_value * .3, dt * 4)
	background.material.set_shader_parameter("brightness", brightnessLerp)
	
	checkProgress()
	runTimer(dt)


	moveScreen(dt)

func checkProgress():
	if progressBar.value >= progressBar.max_value:
		progressBar.max_value *= 10
		multiplier *= 4
		cycles += 1
		cyclesLabel.text = "Cycles: " + str(cycles)
		$AnimationPlayer.play("Cycle_Complete")
		

func runTimer(dt : float):
	timeLeft -= dt
	TimerLabel.text = str(int(timeLeft))
	if timeLeft <= 0:
		loose()

func loose():
	$"Loss Screen".visible = true
	if cycles > 0:
		$"Loss Screen/Cycles".text = "Good job on " + str(cycles) + " cycles, though!!!"


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func moveScreen(dt : float):
	var center = get_viewport_rect().size/2
	var mousePos = get_viewport().get_mouse_position() - center
	
	position = lerp(position, -mousePos/130, dt * 3)
