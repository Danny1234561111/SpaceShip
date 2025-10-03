extends Node2D

var speed: float = 0
var max_speed: float = 1000
@onready var sprite: Sprite2D = get_node("ShipArea/ShipSprite/ShieldSprite")
@onready var spriteFire: Sprite2D = get_node("ShipArea/Fire")
@onready var timer: Timer = Timer.new()
@export var object_type: String = "ship"


func _ready():
	add_child(timer)
	timer.wait_time = 5.0
	timer.one_shot = true
	timer.timeout.connect(_on_timer_timeout)


func _process(delta: float) -> void:	
	if Input.is_action_pressed("ui_left"):
		rotation -= 0.1
		
	if Input.is_action_pressed("ui_right"):
		rotation += 0.1
	if Input.is_action_pressed("ui_up"):
		speed += 5
		
		if speed > max_speed:
			speed = max_speed
			
	if Input.is_action_pressed("ui_down"):
		speed -= 5
		
		if speed < 0:
			speed = 0
	spriteFire.scale = Vector2(speed/20000, speed/20000)
	var ship_global_position = global_position
	var fire_offset = Vector2(0, -30-speed/25)
	fire_offset = fire_offset.rotated(rotation)
	spriteFire.global_position = ship_global_position + fire_offset
	
	
	
	var x = 0.1 * cos(rotation + PI/2)
	var y = 0.1 * sin(rotation + PI/2)
	position += speed * delta * Vector2(x, y).normalized()
	
	
func damage():
	sprite.visible = false
	timer.start()
	
	
func _on_timer_timeout():
	sprite.visible = true
