extends Area2D
@onready var collected: AudioStreamPlayer2D = $Collected

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		collected.play()
		visible = false
		set_deferred("monitoring", false)

		await get_tree().create_timer(0.2).timeout
		queue_free()
