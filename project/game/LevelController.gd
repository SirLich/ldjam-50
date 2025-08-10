extends Spatial

var desert_tile = preload("res://actors/DesertPath/DesertPath.tscn")
export var start_location = Vector3(0,0,0)
export var tile_size_length = 100.0
var current_tile = 1
export var starting_tiles = 5
func _ready():
	for i in range(5):
		add_section()

	
func add_section():
	print("ADDING SECTION AT COORDS: ")
	var instance = desert_tile.instance()
	add_child(instance)
	var loc = start_location
	start_location.x = current_tile * tile_size_length
	instance.translation = loc
	current_tile += 1
	
	# TODO: Also move the path ending
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
