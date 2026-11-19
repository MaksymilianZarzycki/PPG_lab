extends RigidBody3D

@export var pull_force: float = 500
var grab_point: Node3D
var grab_active: bool

func _physics_process(delta: float) -> void:
	if grab_active and grab_point:
		linear_damp = 10
		angular_damp = 10
		var direction = global_position.direction_to(grab_point.global_position)
		var distance = global_position.distance_to(grab_point.global_position)
		apply_force(direction * distance * pull_force)
		grab_active = false
	else:
		linear_damp = 0
		angular_damp = 0

func _on_interactable_interaction(sender: Node) -> void:
	if sender.has_method("get_label"):
		sender.get_label().text = "Interaction with " + name
	if sender.has_method("get_grab_point"):
		grab_point = sender.get_grab_point()
		grab_active = true
