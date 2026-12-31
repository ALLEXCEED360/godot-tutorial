extends Control

const CLOUD_SPEED = 12.0
# Width of the sky and its mirrored copy, after which the clouds repeat.
const CLOUD_WIDTH = 6144.0

@onready var clouds: Node2D = $Clouds
@onready var title: Control = $Title
@onready var title_y = title.position.y
var time = 0.0


func _ready() -> void:
	$Play.grab_focus()


func _process(delta: float) -> void:
	time += delta
	clouds.position.x = -fmod(time * CLOUD_SPEED, CLOUD_WIDTH)
	title.position.y = title_y + round(sin(time * 2.0) * 6.0)
