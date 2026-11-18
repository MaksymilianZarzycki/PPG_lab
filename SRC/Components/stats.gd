class_name Stats
extends Resource

signal health_changed(health: int);
signal health_depleted();

@export var max_health: int;
var health: int;

func init():
	health = max_health

func change_health(amount: int):
	health += amount
	health_changed.emit(health)
	if health<=0:
		health = 0
		health_depleted.emit()
