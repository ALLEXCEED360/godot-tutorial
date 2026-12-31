extends CharacterBody2D

# Sent once the death animation is over, so the game can show the Try Again window.
signal died


const SPEED = 100.0
const JUMP_VELOCITY = -300.0
var is_dead = false
var jumps_left = 2
var MAX_JUMPS = 2
@onready var jump: AudioStreamPlayer2D = $Jump
@onready var player_hurt: AudioStreamPlayer2D = $PlayerHurt

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	
	if is_dead:
		return
	# Add the gravity.
	if is_on_floor():
		jumps_left = MAX_JUMPS
	else:
		velocity += get_gravity() * delta
		sprite.play("roll")

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and jumps_left > 0:
		jump.play()
		velocity.y = JUMP_VELOCITY
		jumps_left -= 1

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	
	if direction!=0:
		velocity.x = direction * SPEED
		
		#Play running animation
		if is_on_floor():
			sprite.play("running")
	
		#Flip depending on direction
		sprite.flip_h = direction < 0
	else:
		velocity.x = 0
		
		#Play idle animation
		if is_on_floor():
			sprite.play("idle")
		
	move_and_slide()

func die():
	# Ignore hits once dead, or once the win screen has paused the game.
	if is_dead or get_tree().paused:
		return
	is_dead = true
	player_hurt.play()
	sprite.play("hit")
	await sprite.animation_finished
	sprite.play("death")
	
	var timer = get_tree().create_timer(1.0)
	await  timer.timeout
	
	died.emit()
