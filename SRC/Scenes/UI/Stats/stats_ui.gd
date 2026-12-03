extends Control

@export var stats: Stats

@onready var health_bar: ProgressBar = $PanelContainer/MarginContainer/VBoxContainer/HealthBar
@onready var stamina_bar: ProgressBar = $PanelContainer/MarginContainer/VBoxContainer/StaminaBar
@onready var mana_bar: ProgressBar = $PanelContainer/MarginContainer/VBoxContainer/ManaBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	stats.health_changed.connect(_on_health_changed)
	stats.stamina_changed.connect(_on_stamina_changed)
	stats.mana_changed.connect(_on_mana_changed)

func _on_health_changed(health: int, max_health: int):
	health_bar.value = (health as float)/(max_health  as float) * 100
func _on_stamina_changed(stamina: int, max_stamina: int):
	stamina_bar.value = (stamina  as float)/(max_stamina  as float) * 100
func _on_mana_changed(mana: int, max_mana: int):
	mana_bar.value = (mana as float)/(max_mana  as float) * 100
