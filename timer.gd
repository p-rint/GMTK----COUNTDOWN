extends ColorRect

@onready var TimerLabel: Label = $Label
@export var timeLeft := 99.0
@export var active := true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if active:
		timeLeft -= delta
		TimerLabel.text = str(int(timeLeft))
		$Lock.visible = false
	else:
		$Lock.visible = true
