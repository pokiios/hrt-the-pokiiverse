extends CharacterBody2D
class_name Creature

@export_category("Racer Stats")
@export var moveSpeed : float
@export var charName : String

@export_category("Sprite Variations")
@export var sprite_up : Texture2D
@export var sprite_down : Texture2D
@export var sprite_left : Texture2D
@export var sprite_right : Texture2D

@onready var sprite : Sprite2D = $Sprite
@onready var label : Label = $Label

var movement_velocity : Vector2
var collision
var rand_range : float

func _ready():
	rand_range = randf_range(1, 2*PI)
	get_tree().paused = false
	sprite.texture = sprite_up
	label.text = charName
	velocity = Vector2(sin(rand_range), cos(rand_range)) # Thank you moot :D
	collision = move_and_collide(velocity.normalized() * moveSpeed/5)
	call_deferred("sprite_to_poly")

func sprite_to_poly():
	var data = sprite_up.get_image()
	
	var bitmap = BitMap.new()
	bitmap.create_from_image_alpha(data, 0.1)
	
	var polys = bitmap.opaque_to_polygons(
		Rect2(
			Vector2.ZERO,
			 sprite_up.get_size()
		)
		,1
	)
	
	for poly in polys:
		var collision_polygon = CollisionPolygon2D.new()
		collision_polygon.polygon = poly
		add_child(collision_polygon)
	
		if sprite.centered:
			collision_polygon.position -= Vector2(bitmap.get_size()/2)
	
func _physics_process(delta):
	collision = move_and_collide(velocity.normalized() * moveSpeed * delta)
	if collision:
		$AudioStreamPlayer2D.play()
		velocity = velocity.bounce(collision.get_normal())
		var collision_angle = rad_to_deg(velocity.normalized().angle()) # Calculate the angle
		print(charName, ": ", collision_angle)
		_sprite_change(collision_angle)


func _sprite_change(collision_angle):
	if collision_angle >= -45 and collision_angle <= 45:
		sprite.texture = sprite_down
	elif collision_angle >= -135 and collision_angle <= -46:
		sprite.texture = sprite_right
	elif collision_angle >= 46 and collision_angle <= 135:
		sprite.texture = sprite_left
	else:
		sprite.texture = sprite_up
