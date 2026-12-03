extends Control

@export var marker_scene: PackedScene
@export var radius: float
@export var icons: Control
@export var background: TextureRect

@export var viewport: Viewport

var active_markers: Array[Node2D]

func _ready() -> void:
	background.texture = viewport.get_texture()

func _on_minimap_area_mini_map_update(markers: Dictionary[Vector2, Color]) -> void:
	for marker in active_markers:
		if marker:
			marker.queue_free()
		
	for marker in markers:
		var new_marker:Node2D = marker_scene.instantiate()
		icons.add_child(new_marker)
		new_marker.position = marker*radius
		new_marker.modulate = markers[marker]
		active_markers.append(new_marker)
