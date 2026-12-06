extends ParallaxBackground

onready var sky = $"Sky/Background-1"

var scroll_speed = 100

func _ready():
	print("Hello World! This is a Flappy Bird game!")
	randomize()
	sky.texture = load("res://FlappyAsset/background-" + String(randi() % 2 + 1) + ".png")


func _process(delta):
	scroll_offset.x -= delta * scroll_speed
