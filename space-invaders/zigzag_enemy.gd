extends Area2D

var speed_y = 150 
var amplitude = 120 
var frequency = 5 

var start_x = 0.0 
var time_passed = 0.0 


var laser_scene = preload("res://enemy_laser.tscn")
var shoot_timer = 0.0
var shoot_delay = 1.0 

func _ready():
	start_x = position.x

func _physics_process(delta):
	time_passed += delta
	
	
	position.y += speed_y * delta
	position.x = start_x + sin(time_passed * frequency) * amplitude
	
	
	shoot_timer += delta
	if shoot_timer >= shoot_delay:
		shoot_timer = 0.0
		shoot()
	
	if position.y > 1000:
		queue_free()


func shoot():
	var laser = laser_scene.instantiate()
	laser.global_position = global_position
	get_tree().current_scene.add_child(laser)
