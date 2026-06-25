extends Area2D

var speed = 580
var laser_scene = preload("res://laser.tscn") 


var has_shield = false
var shield_time = 0.0

func _physics_process(delta):

	var direction = Input.get_axis("ui_left", "ui_right")
	position.x += direction * speed * delta
	
	var screen_width = get_viewport_rect().size.x
	position.x = clamp(position.x, 30, screen_width - 30)

	
	if Input.is_action_just_pressed("ui_accept"):
		shoot()

	
	if has_shield:
		shield_time -= delta 
		
	
		if shield_time <= 0:
			has_shield = false
			$ShieldSprite.hide()


func shoot():
	var laser = laser_scene.instantiate()
	laser.position = position
	get_parent().add_child(laser)

func _on_area_entered(area):
	
	
	if area.is_in_group("enemies") or area.is_in_group("enemy_lasers"):
		
		
		if area.is_in_group("enemy_lasers"):
			area.queue_free()
	
		elif area.is_in_group("enemies"):
			area.queue_free()
		
		
		if has_shield:
		
			has_shield = false
			$ShieldSprite.hide()
		else:
		
			get_tree().call_group("main_scene", "lose_life") 



func activate_shield():
	has_shield = true
	shield_time = 7.0 
	$ShieldSprite.show() 
