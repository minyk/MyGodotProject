extends CharacterBody2D

@export var speed = 300.0
@export var health = 100.0
var level = 1
var experience = 0
var experience_required = 100

func _ready():
	add_to_group("player")

func gain_xp(amount):
	experience += amount
	print("XP: ", experience, "/", experience_required)
	if experience >= experience_required:
		level_up()

func level_up():
	level += 1
	experience -= experience_required
	experience_required = int(experience_required * 1.2)
	print("LEVEL UP! Level: ", level)
	# Heal on level up
	health = 100.0

func _physics_process(delta):
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction:
		velocity = direction * speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO, speed)

	move_and_slide()

func take_damage(amount):
	health -= amount
	print("Player Health: ", health)
	if health <= 0:
		# Game Over logic
		get_tree().reload_current_scene()
