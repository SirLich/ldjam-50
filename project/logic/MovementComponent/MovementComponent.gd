extends Node

export var movement_speed = 10.0

var parent : Spatial

func _ready():
	parent = get_node("..")

func _process(delta):
	parent.translation.x += movement_speed * delta
