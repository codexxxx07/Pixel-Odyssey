extends Area2D
signal player_died(body)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("Ouch")
		emit_signal("player_died", body)
