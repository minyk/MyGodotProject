extends Area2D

@export var speed = 600.0
@export var damage = 5.0
var direction = Vector2.RIGHT

func _ready():
	# Destroy bullet after 3 seconds to prevent lag
	await get_tree().create_timer(3.0).timeout
	queue_free()

func _physics_process(delta):
	position += direction * speed * delta

func _on_body_entered(body):
	if body.has_method("take_damage") and not body.is_in_group("player"):
		body.take_damage(damage)
		queue_free()
