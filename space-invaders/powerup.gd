extends Area2D

var speed = 150 

func _physics_process(delta):
	position.y += speed * delta
	
	
	var player = get_tree().get_first_node_in_group("player")
	if player and global_position.distance_to(player.global_position) < 40:
		player.activate_shield() 
		queue_free() 

	if position.y > 1000:
		queue_free()
