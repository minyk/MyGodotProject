extends Area2D

var xp_amount = 10
var target = null
var speed = 500.0

func _physics_process(delta):
	if target:
		global_position = global_position.move_toward(target.global_position, speed * delta)
		if global_position.distance_to(target.global_position) < 10:
			if target.has_method("gain_xp"):
				target.gain_xp(xp_amount)
			queue_free()

func _on_body_entered(body):
	if body.is_in_group("player"):
		target = body
