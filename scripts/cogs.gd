extends Node

@onready var cogs := get_children()
var reverse := false

var speed: float = 0

func _physics_process(delta: float) -> void:
	speed = 50
	for cog in cogs:
		speed *= 1.5
		reverse = not reverse
		cog.rotation_degrees.z += (delta * speed) * 1. if not reverse else -1.
