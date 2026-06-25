extends Area2D

var speed = 200 
var laser_scene = preload("res://enemy_laser.tscn") 

var shoot_timer = 0.0 
var shoot_delay = 1.5 

func _physics_process(delta):
	position.y += speed * delta
	
	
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

func _process(delta):

	position.y += speed * delta 

	
	if position.y > 1000: 
		get_tree().current_scene.lose_life() 
		queue_free() 
