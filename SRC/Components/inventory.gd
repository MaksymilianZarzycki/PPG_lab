class_name Inventory
extends Resource

signal inventory_update()

@export var items: Dictionary[Item, int]
@export var money: int: set = set_money

func add_item(item: Item):
	if items.has(item):
		items[item]+=1
	else:
		items[item] = 1
	inventory_update.emit()

func remove_item(item: Item):
	if items[item] and items[item]>1:
		items[item]-=1
	else:
		items.erase(item)
	inventory_update.emit()

func drop_item(item: Item, parent: Node, position: Vector3):
	if not item.world_scene_path:
		return
	var new_item =  load(item.world_scene_path).instantiate()
	parent.add_child(new_item)
	new_item.global_position = position
	remove_item(item)

func set_money(value: int):
	money = value
	inventory_update.emit()
 
