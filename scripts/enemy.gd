extends CharacterBody2D

@export var speed = 100.0
@export var health = 10.0
@export var damage = 5.0

var player_ref: Node2D = null
var gem_scene = preload("res://scenes/gem.tscn")

func _ready():
	add_to_group("enemy")
	# Find the player in the scene tree
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		player_ref = players[0]

func _physics_process(delta):
	if player_ref:
		# Calculate direction to player
		var direction = global_position.direction_to(player_ref.global_position)
		velocity = direction * speed
		move_and_slide()

func take_damage(amount):
	health -= amount
	# Simple flash effect or knockback could go here
	modulate = Color(10, 10, 10) # Flash white (requires raw values > 1 for Glow, or just bright)
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color.WHITE, 0.1)
	
	if health <= 0:
		die()

func die():
	var gem = gem_scene.instantiate()
	gem.global_position = global_position
	get_parent().call_deferred("add_child", gem)
	queue_free()
