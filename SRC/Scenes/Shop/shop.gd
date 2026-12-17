extends StaticBody3D

@export var shop_ui: Control
@export var inventory: Inventory

func _on_interactable_interaction(sender: Node) -> void:
	shop_ui.open(sender, self)
