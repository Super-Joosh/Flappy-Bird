extends ParallaxBackground

onready var layer_node = $"Layer/Sprite"
enum BRO {GROUND, SKY}
export(BRO) var sprite = BRO.GROUND

var scroll_speed = 100

func _ready():
	randomize()
	if (sprite == 0):
		layer_node.texture = load("res://FlappyAsset/base.png")
	elif (sprite == 1):
		layer_node.texture = load("res://FlappyAsset/background-" + String(randi() % 2 + 1) + ".png")


func _process(delta):
	scroll_offset.x -= delta * scroll_speed
