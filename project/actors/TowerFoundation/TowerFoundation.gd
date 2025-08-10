extends Spatial

export var chance = 40
var is_empty

var tower = preload("res://actors/SlingshotTower/SlingshotTower.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	# Prevent too many fom spawning
	if (rand_range(0, 100) > chance):
		queue_free()
		
	# Setup
	is_empty = true
	
	# Bindings
	$ClickArea.connect("input_event", self, "create_tower")
#	$ClickArea.connect("mouse_entered", self, "create_tower")
	


func create_tower(camera: Object, event: InputEvent, position: Vector3, normal: Vector3, shape_idx: int):
	if is_empty and event is InputEventMouseButton:
		is_empty = false
		
		var instance = tower.instance()
		add_child(instance)
		
		print("Adding Tower!")
		
		$tower_foundation.hide()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
