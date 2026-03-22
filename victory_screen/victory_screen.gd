extends Node2D

func _ready() -> void:
	SceneFader.fade_in(0.5)

func _on_texture_button_pressed() -> void:
	await SceneFader.fade_out(0.5)
	get_tree().change_scene_to_file("res://main_menu/main_menu.tscn")
