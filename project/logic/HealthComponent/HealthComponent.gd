extends Sprite3D

export var total_health = 100.0

var current_health

func _ready():
	texture = $Viewport.get_texture()
	current_health = total_health
