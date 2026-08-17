class_name LevelManager extends Node

var levels := [
	["base_level", "THIS IS A DEBUG MAP, HOW DID YOU GET HERE?"],
	["level_2", "Go fuck yourself"],
]

signal level_passed

@onready var current: int = PlayerPrefs.get_value("level", 0)

func spawn_level(id: int = current) -> void:
	if id > len(levels) - 1:
		return
	var level_data: Array = levels[id]
	var level_object = load(
		"res://levels/{0}.tscn".format([level_data[0]])
	).instantiate()
	get_tree().get_first_node_in_group("task_label").text = "[wave]{0}[/wave]".format([level_data[1]])
	add_child(level_object)

func next_level(curr: int = current) -> void:
	if curr >= len(levels): return
	var level_id: int = curr + 1
	var current_level_object := get_child(0)
	current_level_object.queue_free()
	spawn_level(level_id)
	current = level_id
	PlayerPrefs.set_value("level", current)

func _ready() -> void:
	Globals.level_manager = self
	spawn_level(current)
	level_passed.connect(func(): next_level(current))
