extends Position3D

export var scroll_speed = 3

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func _input(event):
	if event is InputEventMouseButton:
		if event.is_pressed():
			
			if event.button_index == BUTTON_WHEEL_UP:
				translation.x += 3
				
			if event.button_index == BUTTON_WHEEL_DOWN:
				translation.x -= 3
