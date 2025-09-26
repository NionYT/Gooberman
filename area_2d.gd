extends Area2D

@onready var splash_label: Label = $Label  # the Label node inside the Area2D
@export var splash_text: String = "Whoosh! You completed the game!"

func _ready():
	splash_label.visible = false  # start hidden

func _on_body_entered(body: Node):
	if body.name == "Player":   # check if the player entered
		splash_label.text = splash_text
		splash_label.visible = true

		# Optional: hide again after 2 seconds
		await get_tree().create_timer(2.0).timeout
		splash_label.visible = false


func game(body: Node2D) -> void:
	pass # Replace with function body.
