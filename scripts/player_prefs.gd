# PlayerPrefs.gd
extends Node

const SAVE_PATH := "user://player_prefs.cfg"

var config := ConfigFile.new()

func _ready():
	config.load(SAVE_PATH)

func set_value(key: String, value: Variant) -> void:
	config.set_value("prefs", key, value)
	config.save(SAVE_PATH)

func get_value(key: String, default: Variant = null) -> Variant:
	return config.get_value("prefs", key, default)

func has_key(key: String) -> bool:
	return config.has_section_key("prefs", key)

func delete_key(key: String) -> void:
	config.erase_section_key("prefs", key)
	config.save(SAVE_PATH)
