extends CharacterBody2D

@export var speed := 200
@export var jump_force := -400
@export var gravity := 900
@export var label: NodePath = NodePath("Label")
var heart=""

var hearts := 3 

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta

	var dir= Input.get_axis("ui_left","ui_right")
	if dir:
		velocity.x=dir*speed
	else:
		velocity.x= move_toward(velocity.x,0,speed)
		

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_force

	move_and_slide()

func take_damage(amount):
	hearts -= amount
	update_hearts_ui()
	if hearts <= 0:
		get_tree().reload_current_scene()

func heal(amount):
	hearts = min(3, hearts + amount)
	update_hearts_ui()

func update_hearts_ui():
	var ui_label = get_tree().get_current_scene().get_node("UI/HeartsLabel")
	ui_label.text = "Hearts: " + str(hearts)
