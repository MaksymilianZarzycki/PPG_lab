class_name Inventory
extends Resource

signal inventory_update()

var items: Array[Item]
var money: int

func add_item(item: Item):
	items.append(item)
	inventory_update.emit()

func remove_item(item: Item):
	items.erase(item)
	inventory_update.emit()

func drop_item(item: Item, parent: Node, position: Vector3):
	if not item.world_scene_path:
		return
	var new_item =  load(item.world_scene).instantiate()
	new_item.global_position = position
	parent.add_child(new_item)
	remove_item(item)
	
 
