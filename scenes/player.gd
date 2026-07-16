extends CharacterBody2D


const SPEED : float = 300.0
const JUMP_VELOCITY : float = -400.0
var health : int = 100

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if position.y >= 630:
		health = 0
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()
	
	# Animations
	if direction > 0:
		animated_sprite.flip_h = false
	elif  direction < 0:
		animated_sprite.flip_h = true
		
	if health > 0:
		if velocity.x > 0:
			animated_sprite.play("run")
		else:
			animated_sprite.play("idle")
		if is_on_floor() == false:
			animated_sprite.play("jump")	
	
	if health <= 0:
		animated_sprite.play("death")
		if animated_sprite.frame == 3:
			animated_sprite.pause()
