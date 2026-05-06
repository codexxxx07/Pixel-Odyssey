extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


signal player_died(body)

const speed = 100.0
var direction = -1.0

func _process(delta: float) -> void:
	position.x += direction * speed * delta

func _on_timer_timeout() -> void:
	direction *= -1
	animated_sprite_2d.flip_h = !animated_sprite_2d.flip_h

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and body.alive:
		emit_signal("player_died", body)
