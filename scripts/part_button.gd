class_name PartButton extends Button

@onready var ui: CreationUI = %CreationMenuUI
@export var icon_tex: Texture
@export var part_scene: PackedScene

func _ready() -> void:
	if icon_tex == null:
		push_error("TEXTURE NOT SET")
		return
	if part_scene == null:
		push_error("SCENE NOT SET")
		return
	var icon_image: Image = icon_tex.get_image()
	icon_image.resize(16,16, Image.INTERPOLATE_NEAREST)
	icon = ImageTexture.create_from_image(icon_image)
	icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vertical_icon_alignment = VERTICAL_ALIGNMENT_CENTER
	expand_icon = false
	
	button_down.connect(func(): ui.focused = self)
	button_up.connect(func(): 
		ui.place_module(self)
		ui.focused = null
		)
