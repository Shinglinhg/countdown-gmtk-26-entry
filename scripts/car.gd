class_name Car extends Node

@export var engine_force := 800.0
@export var wheel_radius := 8.0

@onready var body := $Chassis
@onready var wheels := $Wheels
"""
func _physics_process(delta):	
	var throttle = Input.get_axis("ui_down", "ui_up")
	if Globals.game_controller.stage == GameController.GameStage.Creation: return
	if throttle != 0:
		var force = Vector2.RIGHT.rotated(body.rotation) * engine_force * throttle
		body.apply_central_force(force)

		var wheel_speed = body.linear_velocity.length() / wheel_radius
		for wheel in wheels.get_children():
			wheel.rotation += wheel_speed * delta
"""
