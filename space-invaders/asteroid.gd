extends Area2D

var explosion_scene = preload("res://asteroid_debris.tscn")
var speed = 70 
var hp = 3 

func _physics_process(delta):
	position.y += speed * delta
	
	if position.y > 1000:
		queue_free()


func take_damage():
	hp -= 1 
	
	
	modulate = Color(1, 0.3, 0.3)
	await get_tree().create_timer(0.1).timeout
	modulate = Color(1, 1, 1) 
	
	
	if hp <= 0:
		var explosion = explosion_scene.instantiate()
		explosion.global_position = global_position
		
		
		get_tree().current_scene.call_deferred("add_child", explosion)
		
		get_tree().call_group("main_scene", "add_score") 
		queue_free()
