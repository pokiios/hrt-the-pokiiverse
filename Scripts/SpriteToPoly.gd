extends Sprite2D

func _ready() -> void:
	$"..".has_readied.connect(sprite_to_poly)

func sprite_to_poly(bitmap):
	bitmap.create_from_image_alpha(texture.get_data())

	var polys = bitmap.opaque_to_polygons(Rect2(Vector2.ZERO, texture.get_size()))
	for poly in polys:
		var collision_polygon = CollisionPolygon2D.new()
		collision_polygon.polygon = poly
		$"..".add_child(collision_polygon)

		# Generated polygon will not take into account the half-width and half-height offset
		# of the image when "centered" is on. So move it backwards by this amount so it lines up.
		if centered:
			collision_polygon.position -= bitmap.get_size()/2
