extends Area2D
@onready var pickup_sound: AudioStreamPlayer2D = $PickupSound


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	hide()
	set_deferred("monitoring", false)
	%GameManager.add_score(5)
	%GameManager.coin_collected()
	pickup_sound.play()
	await pickup_sound.finished
	queue_free()
