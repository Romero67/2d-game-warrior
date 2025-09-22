extends Node2D

@export var mob: PackedScene
var last_position: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spawn_timer_timeout() -> void:
	var marker = get_random_child($ColorRect)
	while marker.position == last_position:
		marker = get_random_child($ColorRect)
	
	var mob_instance: MobSkeletor = mob.instantiate()
	if(can_spawn_at(last_position)):
		add_child(mob_instance)
	
	mob_instance.position = marker.position
	last_position = marker.position
	
	


func get_random_child(node: Node) -> Node:
	var children = node.get_children()
	var random_index = randi() % children.size()
	return children[random_index]

func can_spawn_at(pos: Vector2) -> bool:
	for mob in get_tree().get_nodes_in_group("mob"):
		if mob.position.distance_to(pos) < 20: # o un margen de seguridad
			return false
	return true
