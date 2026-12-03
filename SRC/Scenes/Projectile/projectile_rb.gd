class_name Projectile_RB
extends RigidBody3D

@export var owner_stats: Stats
@export var damage: int
@export var destroy_on_collision: bool = false;
@export var initial_force: float

@export var hitbox: Area3D

@export var hitEffect: PackedScene
@export var destroy_timer: Timer

var direction: Vector3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hitbox.area_entered.connect(_on_area_enter)
	hitbox.body_entered.connect(_on_body_enter)
	call_deferred("apply_impulse", direction * initial_force)

func _on_area_enter(area: Area3D):
	if area is Hurtbox and (area as Hurtbox).get_stats() != owner_stats:
		(area as Hurtbox).hit(damage)
		var new_effect:Node3D = hitEffect.instantiate()
		new_effect.global_transform = global_transform
		get_parent().add_child(new_effect)
		queue_free()

func _on_body_enter(body: Node3D):
		if (body as CollisionObject3D).collision_layer == 1:
			var new_effect:Node3D = hitEffect.instantiate()
			new_effect.global_transform = global_transform
			get_parent().add_child(new_effect)
			if destroy_on_collision:
				queue_free()
			elif destroy_timer:
				destroy_timer.start()

func get_marker_color() -> Color:
	return Color(1,0,1)
