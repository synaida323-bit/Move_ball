extends Node2D

var score = 0
var game_over = false

func _process(delta):
	if game_over:
		return
	score += delta
	$ScoreLabel.text = "Score: " + str(int(score))

func end_game():
	game_over = true
	$GameOverLabel.visible = true
	$ScoreLabel.text = "Final Score: " + str(int(score))


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
