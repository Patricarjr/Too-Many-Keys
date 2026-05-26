extends Area2D
@onready var direction = Globals.bulletspawndir.normalized()
@onready var timer = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("bullets")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer -= delta
	if timer <= 0:
		queue_free()
	global_position += direction * 1000 * delta
