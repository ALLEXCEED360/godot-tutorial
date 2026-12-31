extends AnimatableBody2D

# How far the platform moves from its starting position, in pixels.
@export var travel = Vector2(80, 0)
# Seconds for a one-way trip.
@export var duration = 2.5


func _ready() -> void:
	var start = position
	var tween = create_tween().set_loops().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_trans(Tween.TRANS_SINE)
	tween.tween_property(self, "position", start + travel, duration)
	tween.tween_property(self, "position", start, duration)
