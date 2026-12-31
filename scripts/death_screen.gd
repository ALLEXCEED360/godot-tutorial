extends CanvasLayer

@onready var summary: Label = $Center/Panel/Box/Summary
@onready var try_again: Button = $Center/Panel/Box/TryAgain
@onready var main_menu: Button = $Center/Panel/Box/MainMenu


func _ready() -> void:
	# Ignore the buttons briefly, so a last jump press doesn't click one.
	try_again.disabled = true
	main_menu.disabled = true
	await get_tree().create_timer(0.4).timeout
	try_again.disabled = false
	main_menu.disabled = false
	try_again.grab_focus()


func show_score(coins, total_coins, score) -> void:
	summary.text = "Coins: %d / %d\nScore: %d" % [coins, total_coins, score]


func _on_try_again_pressed() -> void:
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
