class_name Hurtbox
extends Area3D

signal took_damage(damage: int)

@export var stats: Stats

func hit(damage: int):
	took_damage.emit(damage)
	if stats:
		stats.change_health(-damage)

func get_stats():
	return stats
