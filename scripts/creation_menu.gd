class_name CreationUI extends Control

@onready var cursor: TextureRect = get_tree().get_first_node_in_group("cursor")
@export var cursor_speed := 20.0

var focused: PartButton

@onready var car: Car = get_tree().get_first_node_in_group("car")
@onready var chassis: RigidBody2D = car.get_node("Chassis")
@onready var detector: Area2D = chassis.get_node("PlacementDetector")

var can_place: bool = false

func _ready():
	detector.body_entered.connect(_on_body_entered)
	detector.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Chassis":
		can_place = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Chassis":
		can_place = false

func _process(delta: float) -> void:
	var mouse_world := get_viewport().get_camera_2d().get_global_mouse_position()
	detector.global_position = mouse_world

	if focused == null: 
		cursor.global_position = Vector2(-128,-128)
		return
	if cursor.global_position.distance_to(mouse_world) > 20:
		cursor.global_position = mouse_world
	else:
		cursor.global_position = cursor.global_position.lerp(
			mouse_world,
			1.0 - exp(-cursor_speed * delta)
		)
	cursor.texture = focused.icon_tex
	cursor.modulate = Color.RED if not can_place else Color.WHITE

func place_module(part: PartButton):
	if not can_place: return
	var module_manager: ModuleManager = car.get_node("Modules")
	module_manager.attach(part.part_scene)
