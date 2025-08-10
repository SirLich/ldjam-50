extends Spatial

export var projectile_type : PackedScene
export var delay : float = 3
export var max_range : float

# Called when the node enters the scene tree for the first time.
func _ready():
	var shape = $Area/CollisionShape.shape as CylinderShape
	shape.radius = max_range
	shape.height = 1000
	
	$LaunchTimer.wait_time = delay
	$LaunchTimer.connect("timeout", self, "shoot")
	
func shoot():
	var target : Spatial = find_target()
	if target:
		var instance = projectile_type.instance()
		get_tree().root.add_child(instance)
		var projectile : Projectile = instance.get_node('ProjectileComponent')
		
		var target_entity = target.get_node('../..')
		projectile.setup(target_entity.translation)
		print(target_entity.name)

func find_target():
	for entity in $Area.get_overlapping_areas():
		if entity.is_in_group('target'):
			return entity
	return null
