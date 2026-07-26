extends MeshInstance3D

@export var active = true

@export var percent = 0
@export var multiplier = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	get_surface_override_material(0).albedo_color = Color(1 + (percent/25),1 + (percent/25),1 + (percent/25))
	pass
	


func addPercent(p : float):
	percent += p * multiplier
