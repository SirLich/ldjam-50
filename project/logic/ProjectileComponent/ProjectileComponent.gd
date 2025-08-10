extends Node
class_name Projectile

export var time_to_hit : float
var target_position : Vector3
var target_actor : Spatial
var gravity = 9.8
var velocity : Vector3
var parent : Spatial
func _ready():
	velocity = Vector3(0, 1, 0)
	parent = get_node("..") 
	
func setup(target_position):
	print(target_position)
	self.target_position = target_position
	parent.translation = target_position

func _process(delta):
	
	parent.translation += velocity * delta
