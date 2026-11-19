extends StaticBody3D

@onready var label_3d: Label3D = $Label3D

@export var chunk: PackedScene
@export var max_health:int = 100
var health:int

func _ready() -> void:
	health = max_health

func _on_hurtbox_took_damage(damage: int) -> void:
	health -= damage
	label_3d.text = str(health) +"/"+str(max_health)
	if health<=0:
		for i in range(5):
			var new_chunk = chunk.instantiate()
			get_parent().add_child(new_chunk)
			new_chunk.global_position = global_position
			var direction = Vector3(randf_range(-1,1),randf_range(-1,1),randf_range(-1,1)).normalized()
			(new_chunk as RigidBody3D).apply_impulse(direction * 10)
		queue_free()

func get_marker_color() -> Color:
	return Color(1,0,0)
