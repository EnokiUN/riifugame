extends Area2D

@export var unlocked = 1

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Rewwwplace with function body.


# Called every frame. sds'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body):
	if body.is_in_group("player"):
		body.unlock_colour(unlocked)
		queue_free()
