extends StaticBody2D

var speed = Vector2(200, 150)

func _process(delta):
	if get_parent().game_over:
		return
		
	var new_pos = position + speed * delta
	
	if new_pos.x <= 20 or new_pos.x >= 1132:
		speed.x = -speed.x
	if new_pos.y <= 20 or new_pos.y >= 628:
		speed.y = -speed.y
		
	position += speed * delta
