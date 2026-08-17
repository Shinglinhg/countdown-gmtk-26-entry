class_name GameController extends Node2D

enum GameStage {
	Creation,
	Game
}

var stage: GameStage = GameStage.Creation
var prev_stage: GameStage = GameStage.Game
@onready var chassis := $Car/Chassis

func toggle_camera_state() -> void:
	var main_cam: Camera2D = $MainCamera
	var car_cam: Camera2D = chassis.get_node("CarFocusCamera")

	if main_cam.is_current():
		main_cam.enabled = false
		car_cam.enabled = true
		car_cam.make_current()
	else:
		car_cam.enabled = false
		main_cam.enabled = true
		main_cam.make_current()
		
func refresh_stage() -> void:
	if stage == prev_stage: return

	var creation_only := get_tree().get_nodes_in_group("creation_only")
	var game_only := get_tree().get_nodes_in_group("game_only")

	toggle_camera_state()

	match stage:
		GameStage.Creation:
			for n in game_only:
				n.visible = false
			for n in creation_only:
				n.visible = true
		GameStage.Game:
			for n in game_only:
				n.visible = true
			for n in creation_only:
				n.visible = false
	prev_stage = stage

func set_game_stage(new_stage: GameStage) -> void:
	if stage == new_stage: return
	stage = new_stage
	refresh_stage()

func _ready() -> void:
	Globals.game_controller = self
	refresh_stage()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("escape"):
		$PauseMenu.visible = not $PauseMenu.visible
	elif event.is_action_pressed(&"j"):
		set_game_stage(GameStage.Creation if stage == GameStage.Game else GameStage.Game)

func _physics_process(_delta: float) -> void:
	get_tree().paused = $PauseMenu.visible
