extends CharacterBody2D
var slowmode = false
var cooldown = 0.3
var timer = 0
var health_cooldown = 1
var health_timer = 0
var shoot = false
var health = 3
@onready var health_bar = %HealthBar
@onready var exp_bar = %ExpBar


func _physics_process(delta):
	if Input.is_action_just_pressed("Shoot") and timer >= cooldown:
		slowmode = false
		shoot = true
		timer = 0
	elif Input.is_action_pressed("Shoot"):
		slowmode = true
		if timer >= cooldown:
			shoot = true
			timer = 0
	else:
		slowmode = false
		
	if Input.is_action_just_pressed(Globals.BIGSHOT) and Globals.canBIGSHOT == true:
		pass
	# Rotate
	if slowmode:
		rotation_degrees += 30 * delta
	else:
		rotation_degrees += 200 * delta
	
	# Knockback
	if shoot:
		if slowmode:
			velocity += Vector2.RIGHT.rotated(rotation) * -135
		elif Input.is_action_just_pressed("Shoot"):
			velocity += Vector2.RIGHT.rotated(rotation) * -400
	velocity *= 0.99
	if velocity.length() < 15:
		velocity = Vector2(0,0)
		
	if timer < cooldown:
		timer += delta # Add time to the shot cooldown timer
	if shoot:
		shoot = false
		Globals.bulletspawn = true
	move_and_slide()
	Globals.PlayerPos = global_position
	health_timer += delta
	
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		if health_timer >= health_cooldown:
			health -= 1
			health_bar.value = health
			health_timer = 0
			if health <= 0:
				get_tree().change_scene_to_file("res://Scenes/game.tscn")
		velocity = (global_position - area.global_position).normalized() * 500
		
func _ready() -> void:
	health_bar.value = health
	
func _process(_delta: float) -> void:
	if Globals.upgrade:
		health_bar.hide()
		exp_bar.hide()
	else:
		health_bar.show()
		exp_bar.show()
