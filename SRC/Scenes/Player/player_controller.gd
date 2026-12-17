class_name Player
extends CharacterBody3D

@export_group("Stats")
@export var stats: Stats
@export var inventory: Inventory
@export_group("Movement")
@export var speed = 3.0
@export var reduced_speed = 2.0
@export var sprint_speed = 8

@export var jump_velocity = 4.5
@export var mouse_sensitivity = 0.01

@export var weapons: Array[ProjectileLauncher]
@export var hud: CanvasLayer
var current_weapon = 0
#@export_group("Nodes")

@onready var camera_3d: Camera3D = $CameraPivot/Camera3D
@onready var camera_pivot: Node3D = $CameraPivot
@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D
@onready var ground_ray: RayCast3D = $GroundRay
@onready var interaction_ray: RayCast3D = $CameraPivot/InteractionRay
@onready var grab_point: Node3D = $CameraPivot/InteractionRay/GrabPoint
@onready var hurtbox: Hurtbox = $Hurtbox

@onready var model: Node3D = $AnimationLibrary_Godot_Standard
@onready var animation_player: AnimationPlayer = $AnimationLibrary_Godot_Standard/AnimationPlayer

var label: Label
var crosshair: Control

var original_collider_height : float
var current_zoom: float
var current_speed: float
var interaction_target: Interactable
var can_move: bool = true

@export_group("RTS movement")
var rts_mode:bool
var rts_move_target:Vector3
@export var target_distance:float

func _ready() -> void:
	current_speed = speed
	camera_3d.make_current()
	current_zoom = camera_3d.position.z
	original_collider_height = collision_shape_3d.shape.height
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	animation_player.play("Idle")
	label = hud.get_node("Label")
	crosshair = hud.get_node("Crosshair")
	
	stats.init()
	
	hurtbox.stats = stats
	for weapon: ProjectileLauncher in weapons:
		weapon.owner_stats = stats

func _physics_process(delta: float) -> void:
	
	if can_move:
		if rts_mode:
			rts_movement(delta)
		else:
			combat()
			movement(delta)
			
			if Input.is_action_pressed("interact"):
				if interaction_target:
					interaction_target.interact(self)
				elif interaction_ray.is_colliding() and interaction_ray.get_collider() is Interactable:
					interaction_target = interaction_ray.get_collider()
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		animation_player.play("Idle")
		
	if Input.is_action_just_released("interact"):
		interaction_target = null
			
	move_and_slide()
	

func _input(event):
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		camera_pivot.rotate_x(-event.relative.y * mouse_sensitivity)
		camera_pivot.rotation.x = clampf(camera_pivot.rotation.x, -deg_to_rad(70), deg_to_rad(70))
	if can_move:
		if event.is_action_pressed("camera_zoom_in"):
			change_zoom(-1)
		if event.is_action_pressed("camera_zoom_out"):
			change_zoom(1)

func change_zoom(val: float):
	camera_3d.position.z += val
	camera_3d.position.z = clampf(camera_3d.position.z, 1.0, 10.0)
	current_zoom = camera_3d.position.z
	
func movement(delta:float) -> void:
	if Input.is_action_pressed("sprint") and stats.stamina > 0:
		current_speed = sprint_speed
		if velocity.length() > 0:
			stats.change_stamina(-stats.sprint_cost * delta)
	else: 
		current_speed = speed
	if not Input.is_action_pressed("sprint"):
		stats.change_stamina(stats.sprint_cost * delta)
			
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
	
	if Input.is_action_just_pressed("crouch"):
		collision_shape_3d.shape.height = original_collider_height / 2
		model.position.y = 0.5
		if ground_ray.is_colliding():
			velocity.y = -10
	if Input.is_action_just_released("crouch"):
		collision_shape_3d.shape.height = original_collider_height
		model.position.y = 0
		

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		
	#Animations
	if not is_on_floor():
		if Input.is_action_pressed("crouch"):
			animation_player.play("Crouch_Idle")
		else:
			animation_player.play("Jump")
	elif input_dir:
		if Input.is_action_pressed("crouch"):
			animation_player.play("Crouch_Fwd")
		else:
			if Input.is_action_pressed("sprint") and stats.stamina > 0:
				animation_player.play("Sprint")
			else:
				animation_player.play("Walk")
	else:
		if Input.is_action_pressed("crouch"):
			animation_player.play("Crouch_Idle")
		else:
			animation_player.play("Idle")

func rts_movement(delta:float) -> void:
	var look_dir:Vector3 = global_position.direction_to(rts_move_target)
	var look_angle:float = -Vector2(look_dir.x,look_dir.z).rotated(deg_to_rad(90)).angle()
	
	if global_position.distance_to(rts_move_target) >= target_distance:
		rotation.y = look_angle
		velocity = look_dir * current_speed
		animation_player.play("Sprint")
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		animation_player.play("Idle")

func combat():
	if Input.is_action_just_pressed("change_weapon_up"):
		for weapon in weapons:
			weapon.visible = false
		current_weapon += 1
		if current_weapon >= weapons.size():
			current_weapon = 0;
	if Input.is_action_pressed("aim"):
		crosshair.visible = true
		camera_3d.position.z = current_zoom - 1
		current_speed = reduced_speed
		weapons[current_weapon].visible = true
		if Input.is_action_pressed("shoot") and stats.mana > 0 and weapons[current_weapon].can_shoot:
				stats.change_mana(-weapons[current_weapon].mana_cost)
				weapons[current_weapon].shoot(-camera_3d.global_basis.z)
	if Input.is_action_just_released("aim"):
		crosshair.visible = false
		camera_3d.position.z = current_zoom 
		current_speed = speed
		for weapon in weapons:
			weapon.visible = false

func on_rts_mode_change(value:bool):
	rts_mode = value
	rts_move_target = global_position
	if !rts_mode:
		camera_3d.make_current()
func on_rts_target_set(target_pos:Vector3):
	rts_move_target = target_pos

func get_label() -> Label:
	return label
	
func get_grab_point() -> Node3D:
	return grab_point

func get_inventory():
	return inventory
