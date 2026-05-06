extends Area2D
signal level_completed(body)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		emit_signal("level_completed", body)
