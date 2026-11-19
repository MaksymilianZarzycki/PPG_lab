extends StaticBody3D

@onready var label_3d: Label3D = $Label3D

var damage_taken: int = 0


func _on_hurtbox_took_damage(damage: int) -> void:
	damage_taken += damage
	label_3d.text = str(damage_taken)
	

func get_marker_color() -> Color:
	return Color(1,0,0)
