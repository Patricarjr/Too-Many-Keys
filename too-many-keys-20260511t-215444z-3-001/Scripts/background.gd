extends Node2D

@export var spacing := 100
@export var line_color := Color(1, 1, 1, 0.08)
@export var line_width := 1.0

func _process(_delta):
	queue_redraw()

func _draw():

	var camera = get_viewport().get_camera_2d()

	if camera == null:
		return

	var screen_size = get_viewport_rect().size * 1.2
	var cam_pos = camera.global_position

	var start_x = floor((cam_pos.x - screen_size.x / 2) / spacing) * spacing
	var end_x = cam_pos.x + screen_size.x / 2 + spacing

	var start_y = floor((cam_pos.y - screen_size.y / 2) / spacing) * spacing
	var end_y = cam_pos.y + screen_size.y / 2 + spacing

	# Vertical lines
	for x in range(int(start_x), int(end_x), spacing):

		draw_line(
			to_local(Vector2(x, start_y)),
			to_local(Vector2(x, end_y)),
			line_color,
			line_width
		)

	# Horizontal lines
	for y in range(int(start_y), int(end_y), spacing):

		draw_line(
			to_local(Vector2(start_x, y)),
			to_local(Vector2(end_x, y)),
			line_color,
			line_width
		)
