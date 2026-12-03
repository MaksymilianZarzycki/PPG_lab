extends Area3D

enum STAT {HEALTH, STAMINA, MANA}
@export var stat: STAT = 0
@export var amount: float = 1
@export var cooldown: float = 1

@onready var cooldown_timer: Timer = $CooldownTimer
@onready var label_3d: Label3D = $Label3D

var hurtboxes: Array[Hurtbox]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cooldown_timer.wait_time = cooldown
	label_3d.text = STAT.find_key(stat) + " " + str(amount)

func _on_area_entered(area: Area3D) -> void:
	if area is Hurtbox:
		hurtboxes.append(area)
		if cooldown_timer.is_stopped():
			cooldown_timer.start()

func _on_area_exited(area: Area3D) -> void:
	if area is Hurtbox:
		hurtboxes.erase(area)
		if hurtboxes.is_empty():
			cooldown_timer.stop()

func _on_cooldown_timer_timeout() -> void:
	for hurtbox : Hurtbox in hurtboxes:
		if hurtbox.stats == null:
			continue
			
		var target_stats: Stats = hurtbox.get_stats()
		match stat:
			STAT.HEALTH:
				target_stats.change_health(amount)
			STAT.STAMINA:
				target_stats.change_stamina(amount)
			STAT.MANA:
				target_stats.change_mana(amount)
