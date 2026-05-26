extends Node
var enemy_scene = preload("res://Scenes/enemy.tscn")
var timer = 1
const cooldown = 2
var spawn_location = Vector2()
@onready var screen_size = get_viewport().get_visible_rect().size
var min_dist = 0
var max_dist = 0
var angle = 0
var dir = Vector2()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func spawn():
	Globals.enemy_count += 1
	min_dist = screen_size.length() * 0.55
	max_dist = min_dist + 100
	angle = randf() * TAU
	dir = Vector2.RIGHT.rotated(angle)
	var dist = randf_range(min_dist, max_dist)
	spawn_location = Globals.PlayerPos + dir * dist
	var enemy = enemy_scene.instantiate()
	%EnemyContainer.add_child(enemy)
	enemy.global_position = spawn_location

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	if timer >= cooldown:
		timer = 0
		if Globals.enemy_count < Globals.max_enemies:
			spawn()
