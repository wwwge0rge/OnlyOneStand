extends CharacterBody2D

const SPEED = 300.0


func get_input():
	var input_direction = Input.get_vector("Left","Right","Up","Down")
	velocity = input_direction * SPEED

func _physics_process(_delta):
	# Check to see if character is running or idle
	if velocity.length() > 0:
		$AnimatedSprite2D.play("walk")
	else:
		$AnimatedSprite2D.play("idle")
	
	# Flip animation depending on direction
	if velocity.x !=0:
		if velocity.x > 0:
			$AnimatedSprite2D.flip_h = false
		else:
			$AnimatedSprite2D.flip_h = true
	
	# Check for direction to move
	get_input()
	move_and_slide()
