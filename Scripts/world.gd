extends Node2D

func _ready() -> void:
	_setup_level()

func game_over():
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")

func _on_level_completed(body):
	print("Level Complete 🎉")

	# optional: player freeze / animation
	if body.has_method("die"):
		body.die()

	await get_tree().create_timer(0.5).timeout

	# 🎮 Level Complete scene
	get_tree().change_scene_to_file("res://scenes/level_completion.tscn")
	
func _setup_level() -> void:
	var enemies = $"."/Enemies
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)

	var spikes = $"."/Obstacles
	if spikes:
		for spike in spikes.get_children():
			if spike.has_signal("player_died"):
				spike.player_died.connect(_on_player_died)
				
	var waters = $"."/Water
	if waters:
		for water in waters.get_children():
			if water.has_signal("player_died"):
				water.player_died.connect(_on_player_died)
				
	var killzones = $"."/KillZone
	if killzones:
		for kz in killzones.get_children():
			if kz.has_signal("player_died"):
				kz.player_died.connect(_on_player_died)
				
	var portals = $"."/Portals
	if portals:
		for portal in portals.get_children():
			if portal.has_signal("level_completed"):
				portal.level_completed.connect(_on_level_completed)


func _on_player_died(body):
	print("Player Killed")

	if body.has_method("die"):
		body.die()

	# ⏳ delay for animation
	await get_tree().create_timer(0.6).timeout

	# 🎮 Game Over screen
	game_over()
