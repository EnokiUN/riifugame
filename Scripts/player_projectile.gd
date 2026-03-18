extends RigidBody2D

func _process(delta):
	$Sprite2D.rotate(PI/10)
	var scale = %Lifetime.time_left / %Lifetime.wait_time / 2
	$Sprite2D.scale = Vector2(scale, scale)
	%Trail.self_modulate.a = scale * 2
	
func _on_lifetime_timeout():
	queue_free()
