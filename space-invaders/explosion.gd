extends CPUParticles2D

func _ready():
	await get_tree().process_frame 
	emitting = true
	
	
	await get_tree().create_timer(lifetime).timeout
	queue_free()
