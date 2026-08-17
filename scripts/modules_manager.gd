class_name ModuleManager extends Node2D

var children: Array[Node]

func _ready() -> void:
	reload_children()

func reload_children():
	children = get_children()

func attach(part: PackedScene):
	var mouse_pos := get_viewport().get_camera_2d().get_global_mouse_position()
	var mod := part.instantiate()
	mod.global_position = mouse_pos - global_position
	add_child(mod)
	reload_children()

func _physics_process(_delta: float) -> void:
	for c: RigidBody2D in children:
		c.freeze = Globals.game_controller.stage == GameController.GameStage.Creation
		c.sleeping = Globals.game_controller.stage == GameController.GameStage.Creation
		if c.is_in_group("wheels"):
			var joint: PinJoint2D = c.get_node("Joint")
			joint.motor_enabled = true
			joint.motor_target_velocity = -10
		elif c.is_in_group("thrusters"):
			pass
