extends Node2D
@onready var enemy_path1: PathFollow2D = $enemy_path/PathFollow2D
@onready var enemy_path2: PathFollow2D = $enemy_path/PathFollow2D2
@onready var enemy_path3: PathFollow2D = $enemy_path/PathFollow2D3

@onready var player: CharacterBody2D = $player
@onready var you_died: CenterContainer = $CanvasLayer/UI/YouDied

var gameover: bool = false

func _ready() -> void:
	you_died.hide()

func _process(_delta: float) -> void:
	if not gameover:
		enemy_path1.progress += 1
		enemy_path2.progress += 2
		enemy_path3.progress += 3
		# if the player is killed, show the you died text
		if not is_instance_valid(player):
			gameover = true
	# show the you died ui when the game is over
	you_died.visible = gameover


func _on_play_again_button_pressed() -> void:
	get_tree().reload_current_scene()
	gameover = false
