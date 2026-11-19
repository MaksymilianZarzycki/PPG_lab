class_name Interactable
extends Area3D

signal interaction(sender: Node)

func interact(sender: Node):
	interaction.emit(sender)
