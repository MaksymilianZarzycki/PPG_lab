class_name Stats
extends Resource

signal health_changed(health: int, max_health: int)
signal stamina_changed(stamina: int, max_stamina: int)
signal mana_changed(mana: int, max_mana: int)

@export var base_max_health: int = 100
@export var base_max_stamina: int = 100
@export var base_max_mana: int = 100

@export var sprint_cost: float = 1

var max_health: int
var health: int = 0
var health_real: float = 0

var max_stamina: int
var stamina: int = 0
var stamina_real: float = 0

var max_mana: int
var mana: int = 0 
var mana_real: float = 0

func init():
	max_health = base_max_health
	change_health(max_health)
	
	max_stamina = base_max_stamina
	change_stamina(max_stamina)
	
	max_mana = base_max_mana
	change_mana(max_mana)

func change_health(amount: float):
	health_real += amount
	if health_real<=0:
		health_real = 0
	if health_real > max_health:
		health_real = max_health
	health = (health_real as int)
	health_changed.emit(health, max_health)
	

func change_stamina(amount: float):
	stamina_real += amount
	if stamina_real<=0:
		stamina_real = 0
	if stamina_real > max_stamina:
		stamina_real = max_stamina
	stamina = (stamina_real as int)
	stamina_changed.emit(stamina, max_stamina)
	

func change_mana(amount: float):
	mana_real += amount
	if mana_real<=0:
		mana_real = 0
	if mana_real > max_mana:
		mana_real = max_mana
	mana = (mana_real as int)
	mana_changed.emit(mana, max_mana)
	
