extends CPUParticles2D

func _ready():
	emitting = true 
	

	var timer = get_tree().create_timer(1.0)
	timer.timeout.connect(queue_free)
