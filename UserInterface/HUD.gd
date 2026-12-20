extends TextureButton

signal startGame

onready var banner = $Banner
onready var score_container = $ScoreContainer
onready var point_score_container = $ScorePanel/PointScoreContainer
onready var best_score_container = $ScorePanel/BestScoreContainer
onready var player = $"../Player"
onready var spawner = $"../Sky/pipe_spawner/Timer"

var score = 0
var best_score = 0

func _on_HUD_pressed():
	disabled = true
	banner.hide()
	emit_signal("startGame")

func _on_RestartButton_pressed():
	get_tree().reload_current_scene()

func _on_HUD_startGame():
	player.start()
	spawner.start()
