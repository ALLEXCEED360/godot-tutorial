extends Node2D

const WIN_SCREEN = preload("res://scenes/win_screen.tscn")
const DEATH_SCREEN = preload("res://scenes/death_screen.tscn")

var score = 0
var total_coins = 0
var coins_left = 0
@onready var player = $"../Player/Player"
@onready var label: Label = $"../CanvasLayer/Control/ScoreLabel"

func add_score(point):
	score += point
	label.text = "Score: " + str(score)

# Shows the win screen once every coin in the level has been collected.
func coin_collected():
	coins_left -= 1
	if coins_left == 0 and not player.is_dead:
		var win_screen = WIN_SCREEN.instantiate()
		get_parent().add_child(win_screen)
		win_screen.show_score(total_coins, score)

# Shows the Try Again window after the player dies.
func _on_player_died():
	var death_screen = DEATH_SCREEN.instantiate()
	get_parent().add_child(death_screen)
	death_screen.show_score(total_coins - coins_left, total_coins, score)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	total_coins = get_tree().get_nodes_in_group("coins").size()
	coins_left = total_coins
	player.died.connect(_on_player_died)
	label.text = "Score: " + str(score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
