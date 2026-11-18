extends Timer

@export var target: Node

func _ready() -> void:
	timeout.connect(_on_timer_timeout)
	start()

func _on_timer_timeout():
	target.queue_free()
