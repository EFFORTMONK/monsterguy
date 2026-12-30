extends Node2D

var is_dragging: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Floor.position.y = DisplayServer.screen_get_usable_rect().size.y
	get_window().mouse_passthrough_polygon = get_clickable_area($Char/Sprite)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if is_dragging:
		$Char.position = get_global_mouse_position()
		$Char.velocity = Vector2.ZERO
	if $Char.velocity == Vector2.ZERO and not is_dragging:
		get_window().mouse_passthrough_polygon = get_clickable_area($Char/Sprite)
	else:
		get_window().mouse_passthrough_polygon = PackedVector2Array()


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		is_dragging = event.pressed
		if is_dragging:
			get_window().mouse_passthrough_polygon = PackedVector2Array()
		else:
			get_window().mouse_passthrough_polygon = get_clickable_area($Char/Sprite)


func get_clickable_area(sprite: AnimatedSprite2D) -> PackedVector2Array:
	var frame_texture: Texture2D = sprite.sprite_frames.get_frame_texture(sprite.animation, sprite.frame)
	var sprite_size: Vector2 = frame_texture.get_size() * sprite.scale
	var half_size: Vector2 = sprite_size / 2.0
	var top_left: Vector2 = sprite.global_position + Vector2(-half_size.x, -half_size.y)
	var top_right: Vector2 = sprite.global_position + Vector2(half_size.x, -half_size.y)
	var bottom_left: Vector2 = sprite.global_position + Vector2(-half_size.x, half_size.y)
	var bottom_right: Vector2 = sprite.global_position + Vector2(half_size.x, half_size.y)
	var corners: PackedVector2Array = PackedVector2Array([top_left, top_right, bottom_right, bottom_left])
	return corners
