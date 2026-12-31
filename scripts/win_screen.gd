extends CanvasLayer

@onready var summary: Label = $Center/Panel/Box/Summary
@onready var play_again: Button = $Center/Panel/Box/PlayAgain
@onready var main_menu: Button = $Center/Panel/Box/MainMenu


func _ready() -> void:
	# Freeze the game behind this screen.
	get_tree().paused = true
	$WinSound.play()

	# Ignore the buttons briefly, so a last jump press doesn't click one.
	play_again.disabled = true
	main_menu.disabled = true
	await get_tree().create_timer(0.6).timeout
	play_again.disabled = false
	main_menu.disabled = false
	play_again.grab_focus()


func show_score(coins, score) -> void:
	summary.text = "All %d coins collected!\nScore: %d" % [coins, score]


func _on_play_again_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
