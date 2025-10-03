extends Node2D

const MAX_FORCE: float = 1000
const MAX_SPEED: float = 400
const MAX_DISTANCE: float = 200

var acceleration: Vector2 = Vector2(0, 0)
var velocity: Vector2 = Vector2(0, 0)
@onready var window = get_parent().get_window()

@export var object_type: String = "enemy"


func apply_force(force: Vector2):
	acceleration = force
	
	
func seek(target: Vector2):
	var direction = target - global_position
	
	if direction.length() > 2 * MAX_DISTANCE:
		return
	
	var desired_velocity = direction.normalized() * MAX_SPEED
	var m = remap(direction.length(), 0, MAX_DISTANCE, 0, 1)
	var steering = (desired_velocity - velocity) * m
	steering = steering.limit_length(MAX_FORCE)
	apply_force(steering)

	
func flee(target: Vector2):
	var direction = global_position - target
	if direction.length() > 300:
		return
	var desired_velocity = direction.normalized() * MAX_SPEED	
	var steering = (desired_velocity - velocity)
	steering = steering.limit_length(MAX_FORCE)
	apply_force(steering)
	
	
func update(delta: float):
	velocity += acceleration * delta
	velocity = velocity.limit_length(MAX_SPEED)
	global_position += velocity * delta
	acceleration *= 0
	rotation = velocity.angle() - PI/2
	
	
func _process(delta: float) -> void:
	update(delta)
	if global_position.x > window.size.x:
		global_position.x = 0
	if global_position.y > window.size.y:
		global_position.y = 0
	if global_position.x < 0:
		global_position.x = window.size.x
	if global_position.y < 0:
		global_position.y = window.size.y
		
