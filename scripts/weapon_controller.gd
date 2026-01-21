extends Node2D

@export var projectile_scene: PackedScene
@export var cooldown = 0.5

var timer = 0.0

func _process(delta):
	timer -= delta
	if timer <= 0:
		fire()
		timer = cooldown

func fire():
	var enemies = get_tree().get_nodes_in_group("enemy")
	if enemies.is_empty():
		return
		
	var nearest_enemy = null
	var min_dist = INF
	
	for enemy in enemies:
		var dist = global_position.distance_to(enemy.global_position)
		if dist < min_dist:
			min_dist = dist
			nearest_enemy = enemy
			
	if nearest_enemy:
		var proj = projectile_scene.instantiate()
		proj.global_position = global_position
		proj.direction = global_position.direction_to(nearest_enemy.global_position)
		# Add to root so it doesn't move with player
		get_tree().root.add_child(proj)
