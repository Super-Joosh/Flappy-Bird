extends KinematicBody2D

signal update_score

const pipe_texture = "res://FlappyAsset/pipe-green.png"
onready var top_pipe = $top_pipe
onready var bottom_pipe = $bottom_pipe

const SPEED = -100.0
var velocity = Vector2(SPEED, 0)

func _ready():
	pass
	

func _physics_process(delta):
	move_and_collide(velocity * delta)


func _on_screen_exited():
	top_pipe.set_deferred("disabled", true)
	bottom_pipe.set_deferred("disabled", true)
	queue_free()

func _on_Area2D_area_exited(area):
	emit_signal("update_score")

func stop_moving():
	set_physics_process(false)
