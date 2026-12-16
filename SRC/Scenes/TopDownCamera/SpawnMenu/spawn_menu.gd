extends Control

signal spawn_start(scene_path: String)

@export var item_list: Array[Item]
@export var menu_item_scene: PackedScene
@onready var v_box_container: VBoxContainer = $FoldableContainer/VBoxContainer
@onready var label: Label = $PanelContainer/Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(item_list.size()):
		var new_item:Button = menu_item_scene.instantiate()
		new_item.text = item_list[i].name
		new_item.pressed.connect(on_menu_item_pessed.bind(i))
		v_box_container.add_child(new_item)
	label.text = "NONE"

func on_menu_item_pessed(index: int):
	spawn_start.emit(item_list[index].world_scene_path)
	label.text = item_list[index].name

func on_spawn_end():
	label.text = "NONE"
