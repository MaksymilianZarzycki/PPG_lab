class_name PotionItem
extends Item

@export_enum("Health", "Mana", "Stamina") var stat: int = 0
@export var amount: int = 100;

func use(inventory: Inventory, character: Player):
	match(stat):
		0: 
			character.stats.change_health(character.stats.health + amount)
		1:
			character.stats.change_mana(character.stats.mana + amount)
		2:
			character.stats.change_stamina(character.stats.stamina + amount)
	inventory.remove_item(self)
