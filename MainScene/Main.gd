extends Control

onready var player = $Player
onready var spawn_pipe_timer = $Sky/pipe_spawner/Timer


func _ready():
	pass


func _on_Player_gameover():
	spawn_pipe_timer.stop()
	player.player_move(false)
	get_tree().call_group("Pipes", "stop_moving")
