extends Node2D
@export var speed = 40.0
var direction = 1


@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ledge_right: RayCast2D = $LedgeRight
@onready var ledge_left: RayCast2D = $LedgeLeft
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every physics frame, so the raycasts are always up to date.
func _physics_process(delta: float) -> void:
	# Turn around at walls and at the edge of a platform.
	if ray_cast_left.is_colliding() or not ledge_left.is_colliding():
		direction = 1
	if ray_cast_right.is_colliding() or not ledge_right.is_colliding():
		direction = -1
	animated_sprite_2d.flip_h = direction < 0
	position.x +=direction * speed * delta
