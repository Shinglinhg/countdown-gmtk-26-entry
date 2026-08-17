extends MeshInstance3D

const ROT_SPEED := 60.0
const FLOAT_HEIGHT := 0.15
const FLOAT_SPEED := 2.0

var origin: Vector3
var time := 0.0

func _ready() -> void:
	origin = position

func _process(delta: float) -> void:
	time += delta

	rotate_y(deg_to_rad(ROT_SPEED * delta))

	position.y = origin.y + sin(time * FLOAT_SPEED) * FLOAT_HEIGHT

	rotation.x = sin(time * 1.3) * 0.08
	rotation.z = cos(time * 1.7) * 0.05
