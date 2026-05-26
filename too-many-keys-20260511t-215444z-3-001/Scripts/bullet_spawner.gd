extends Node2D
var bullet_scene = preload("res://Scenes/bullet.tscn")


func _ready() -> void:
	pass



func _process(_delta: float) -> void:
	if Globals.bulletspawn == true:
		Globals.bulletspawn = false
		Globals.bulletspawndir = Vector2.RIGHT.rotated(global_rotation)
		var bullet = bullet_scene.instantiate()
		%BulletContainer.add_child(bullet)
		bullet.global_position = global_position
