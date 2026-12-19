extends Node2D

var Pipes = preload("res://Object/Pipes.tscn")

var score = 0

func _ready():
	pass


func _on_Timer_timeout():
	var pipe = Pipes.instance()
	randomize()
	pipe.position.y = randi() % (264 - 120 + 1) + 120
	pipe.position.x = 470
	self.connect("update_score", self, "add_score")
	$"../../CanvasLayer".add_child(pipe)
	
func add_score():
	score += 1
	print(score)
	
