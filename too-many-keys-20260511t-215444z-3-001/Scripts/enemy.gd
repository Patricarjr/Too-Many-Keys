extends CharacterBody2D
@onready var health = 10
@onready var screen_size = get_viewport().get_visible_rect().size
@onready var exp_bar = get_node("/root/Game/Player/CharacterBody2D/CanvasLayer/ExpBar")
@onready var enemy_speed = float(0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%EnemyHitbox.add_to_group("enemy")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	var dir = global_position.direction_to(Globals.PlayerPos)
	if enemy_speed < Globals.max_enemy_speed:
		enemy_speed += Globals.max_enemy_speed / 20
	velocity = dir * enemy_speed
	move_and_slide()
	if global_position.distance_to(Globals.PlayerPos) > screen_size.length() * 0.75:
		queue_free()
		Globals.enemy_count -= 1
		

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullets"):
		health -= 5
		enemy_speed = -200
		area.queue_free() # remove bullet
		if health <= 0:
			queue_free()      # remove enemy
			Globals.enemy_count -= 1
			exp_bar.value += 1
			if exp_bar.value == exp_bar.max_value:
				exp_bar.value = 0
				exp_bar.max_value += 2
				Globals.max_enemies += 2
				Globals.max_enemy_speed += 15
				Globals.upgrade = true
			
func _process(_delta: float) -> void:
	scale = Vector2.ONE * sqrt(health / 10.0)
