extends Control

@export var player: Node
@export var inventory: Inventory
@export var item_scene: PackedScene
@onready var item_container: VBoxContainer = $PanelContainer/MarginContainer/VBoxContainer/ScrollContainer/ItemContainer
@onready var money_label: Label = $PanelContainer/MarginContainer/VBoxContainer/PanelContainer/MarginContainer/MoneyLabel


func _ready() -> void:
	inventory.inventory_update.connect(on_inventory_update)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory"):
		visible = !visible
		player.can_move = !visible
		if visible:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func on_inventory_update():
	for item in item_container.get_children():
		item.queue_free()
	for item: Item in inventory.items:
		var new_item: InventoryUIItem = item_scene.instantiate()
		item_container.add_child(new_item)
		new_item.name_label.text = item.name +" x"+str(inventory.items[item])
		new_item.value_label.text = "$"+str(item.value)
		new_item.item_drop.connect(on_item_drop.bind(item))
		new_item.item_use.connect(on_item_use.bind(item))
	money_label.text = "$: " + str(inventory.money)
		
func on_item_drop(item: Item):
	inventory.drop_item(item,player.get_parent(),player.global_position - player.basis.z)

func on_item_use(item: Item):
	item.use(inventory, player)
