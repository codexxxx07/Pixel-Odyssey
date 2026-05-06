extends Control
@onready var game_over_sound: AudioStreamPlayer = $GameOverSound

func _ready():
	game_over_sound.play() 

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/world.tscn")
