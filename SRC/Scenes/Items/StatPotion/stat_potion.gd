extends RigidBody3D

@export var item: Item

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_interactable_interaction(sender: Node) -> void:
	if sender.has_method("get_label"):
		sender.get_label().text = "Interaction with " + name
	if sender.has_method("get_inventory"):
		sender.get_inventory().add_item(item)
		queue_free()

func get_marker() -> Color:
	return Color(1,1,0)
