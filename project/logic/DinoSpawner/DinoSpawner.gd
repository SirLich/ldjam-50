extends Spatial

export var packed_scene : PackedScene
export var delay : float

# Don't expose, as we want the same for all spawners
var spawn_h_variance = 2.5


func _ready():
	$Timer.wait_time = delay
	$Timer.start()
	$Timer.connect("timeout", self, "spawn_dino")

func spawn_dino():
	print("SPAWNING DINO")
	var instance = packed_scene.instance()
	add_child(instance)
	randomize()
	instance.translation.z += rand_range(-spawn_h_variance, spawn_h_variance)
