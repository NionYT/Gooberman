extends Area2D

@export var splash_label: NodePath  # drag your Label here
@export var splash_text: String = "Whoosh! You completed the game!"

func _on_body_entered(body):
	if body.name == "Player":
		var label = get_node(splash_label)
		label.text = splash_text
		label.visible = true

		# Optional: Hide after 2 seconds
		await get_tree().create_timer(2.0).timeout
		label.visible = false
