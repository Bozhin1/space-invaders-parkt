extends Area2D

var speed = 600
var explosion_scene = preload("res://explosion.tscn")
var powerup_scene = preload("res://powerup.tscn")

func _process(delta):
	position.y -= speed * delta


func _on_area_entered(area):
	
	
	if area.is_in_group("asteroids"):
		area.take_damage()
		queue_free() 
		

	elif area.is_in_group("enemies"):
	
		var explosion = explosion_scene.instantiate()
		explosion.global_position = area.global_position
		get_tree().current_scene.add_child(explosion)
		
	
		if randf() < 0.4: 
			var powerup = powerup_scene.instantiate()
			powerup.global_position = area.global_position
			get_tree().current_scene.call_deferred("add_child", powerup)
			
		
		area.queue_free()
		get_tree().call_group("main_scene", "add_score")
		queue_free() 
