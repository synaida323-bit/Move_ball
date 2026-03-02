extends CharacterBody2D

const SPEED = 300.0

func _physics_process(delta):
	if get_parent().game_over:
		return
		
	var direction = Vector2.ZERO
	
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1
	
	velocity = direction * SPEED
	var collision = move_and_collide(velocity * delta)
	
	if collision:
		print("Hit: ", collision.get_collider().name)
		if collision.get_collider().name == "Enemy":
			get_parent().end_game()
