extends Control

@export var crosshair_gap: int = 6
@export var crosshair_length: int = 8
@export var crosshair_thickness: int = 2
@export var crosshair_color: Color = Color(1, 1, 1, 0.85)

func _ready() -> void:
	set_process(false)
	queue_redraw()

func _draw() -> void:
	var c := get_viewport_rect().size * 0.5
	var g := crosshair_gap
	var L := crosshair_length
	var t := crosshair_thickness
	# up
	draw_rect(Rect2(Vector2(c.x - t * 0.5, c.y - g - L), Vector2(t, L)), crosshair_color)
	# down
	draw_rect(Rect2(Vector2(c.x - t * 0.5, c.y + g), Vector2(t, L)), crosshair_color)
	# left
	draw_rect(Rect2(Vector2(c.x - g - L, c.y - t * 0.5), Vector2(L, t)), crosshair_color)
	# right
	draw_rect(Rect2(Vector2(c.x + g, c.y - t * 0.5), Vector2(L, t)), crosshair_color)
