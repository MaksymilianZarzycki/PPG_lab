extends Area3D

signal mini_map_update(markers: Dictionary[Vector2, Color])
@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D

var detected_objects: Array[Node3D]
var markers: Dictionary[Vector2, Color]

func _physics_process(delta: float) -> void:
	markers.clear()
	for o in detected_objects:
		var color = Color(1,1,0)
		if o.has_method("get_marker_color"):
			color = o.get_marker_color()
		var dir = global_position.direction_to(o.global_position)
		var dist = global_position.distance_to(o.global_position)
		var pos3d = dir * dist / collision_shape_3d.shape.radius
		var pos2d = Vector2(pos3d.x, pos3d.z).rotated(global_rotation.y)
		markers[pos2d] = color
	mini_map_update.emit(markers)

func _on_body_entered(body: Node3D) -> void:
	detected_objects.append(body)

func _on_body_exited(body: Node3D) -> void:
	detected_objects.erase(body)

func _on_area_entered(area: Area3D) -> void:
	detected_objects.append(area)

func _on_area_exited(area: Area3D) -> void:
	detected_objects.erase(area)
