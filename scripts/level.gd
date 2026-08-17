class_name BaseLevel extends TileMapLayer

@onready var manager: LevelManager = get_parent()

func _physics_process(_delta: float) -> void:
	match manager.current:
		0:
			if Input.is_action_just_pressed(&"next_level"):
				manager.next_level()
		1:
			pass
