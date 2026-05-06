extends Control
@onready var victory: AudioStreamPlayer = $Victory

func _ready():
	victory.play()

func _on_nextlevel_pressed() -> void:
	pass # Replace with function body.


func _on_playagain_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/world.tscn")


func _on_mainmenu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
