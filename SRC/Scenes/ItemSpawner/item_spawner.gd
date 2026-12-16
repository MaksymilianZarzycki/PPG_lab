extends Node3D

@export var positions: Array[Node3D]
@export var items: Dictionary[Item, int]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	call_deferred("spawn")
func spawn():
	var weight_sum = 0
	for item: Item in items:
		weight_sum+= items[item]
	for pos: Node3D in positions:
		var weight = 0
		var rng = randi_range(0,weight_sum-1)
		for item: Item in items:
			if items[item] < 1:
				continue
			weight+= items[item]
			if rng < weight:
				if item:
					var new_item = load(item.world_scene_path).instantiate()
					get_parent().add_child(new_item)
					new_item.global_position = pos.global_position
				break
