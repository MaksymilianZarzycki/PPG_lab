extends RigidBody3D

@export var item: Item
@onready var label_3d: Label3D = $Label3D
@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D
@onready var interactable: Interactable = $Interactable

var can_pickup: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label_3d.text = item.name


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_interactable_interaction(sender: Node) -> void:
	if sender.has_method("get_label"):
		sender.get_label().text = "Interaction with " + name
	if sender.has_method("get_inventory") and can_pickup:
		can_pickup = false
		sender.get_inventory().add_item(item)
		audio_stream_player_3d.play()
		visible = false
		
		

func get_marker() -> Color:
	return Color(1,1,0)


func _on_audio_stream_player_3d_finished() -> void:
	queue_free()
