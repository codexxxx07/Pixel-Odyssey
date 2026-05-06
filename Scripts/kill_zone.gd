extends Area2D
signal player_died(body)   

func _on_body_entered(body):
	if body is CharacterBody2D:
		emit_signal("player_died", body)  
