extends Control

var player: Node

@export var item_scene: PackedScene
@onready var item_container: VBoxContainer = $VBoxContainer/HBoxContainer/PlayerPanel/MarginContainer/VBoxContainer/ScrollContainer/ItemContainer
@onready var money_label: Label = $VBoxContainer/HBoxContainer/PlayerPanel/MarginContainer/VBoxContainer/PanelContainer/MarginContainer/MoneyLabel

func inventory_update(inventory: Inventory):
	for item in item_container.get_children():
		item.queue_free()
	for item: Item in inventory.items:
		var new_item: Control = item_scene.instantiate()
		item_container.add_child(new_item)
		new_item.name_label.text = item.name +" x"+str(inventory.items[item])
		new_item.value_label.text = "$"+str(item.value)
	money_label.text = "$: " + str(inventory.money)
		


func open(sender: Node, shop: Node):
	visible = true
	player = sender
	player.can_move = false
	inventory_update(player.inventory)
	inventory_update(shop.inventory)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_close_button_pressed() -> void:
	visible = false
	player.can_move = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
