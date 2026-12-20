extends Control

onready var player = $Player
onready var spawn_pipe_timer = $Sky/pipe_spawner/Timer
onready var ground = $Ground
onready var sky = $Sky 
onready var hub = $HUD/ScoreContainer



func _on_Player_gameover():
	spawn_pipe_timer.stop()
	player.stop_moving()
	ground.set_process(false)
	sky.set_process(false)
	get_tree().call_group("Pipes", "stop_moving")

func start():
	spawn_pipe_timer.start()
	
