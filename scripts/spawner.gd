extends Node2D

@export var enemy_scene: PackedScene
@export var spawn_interval = 1.0
@export var spawn_radius = 800.0 # Slightly outside standard 1152 width

var timer = 0.0
var player_ref: Node2D = null

func _ready():
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		player_ref = players[0]

func _process(delta):
	timer -= delta
	if timer <= 0:
		spawn_enemy()
		timer = spawn_interval

func spawn_enemy():
	if not player_ref:
		return
		
	var angle = randf() * TAU
	var spawn_pos = player_ref.global_position + Vector2(cos(angle), sin(angle)) * spawn_radius
	
	var enemy = enemy_scene.instantiate()
	enemy.global_position = spawn_pos
	get_parent().add_child(enemy)
