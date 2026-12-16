class_name InventoryUIItem
extends Control

signal item_use()
signal item_drop()

@export var name_label: Label
@export var value_label: Label
@export var use_button: Button
@export var drop_button: Button
@export var buttons: PanelContainer


func _on_mouse_entered():
	buttons.show()

func _on_mouse_exited():
	buttons.hide()



func _on_use_button_pressed() -> void:
	item_use.emit()


func _on_drop_button_pressed() -> void:
	item_drop.emit()
