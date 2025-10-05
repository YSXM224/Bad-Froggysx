extends CharacterBody2D

@export var speed := 200
@export var jump_force := -400
@export var gravity := 900
var hearts := 5

func _physics_process(delta):
	velocity.y += gravity * delta

	if Input.is_action_pressed("ui_right"):
		velocity.x = speed
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -speed
	else:
		velocity.x = 0

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_force

	move_and_slide()

func take_damage(amount):
	hearts -= amount
	print("Hearts:", hearts)
	if hearts <= 0:
		get_tree().reload_current_scene()

func heal(amount):
	hearts = min(5, hearts + amount)
