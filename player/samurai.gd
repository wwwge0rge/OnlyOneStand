extends CharacterBody2D
const SPEED = 300.0
var isAttacking = false


func get_input():
	var input_direction = Input.get_vector("Left","Right","Up","Down")
	velocity = input_direction * SPEED

func _physics_process(_delta):

	# Check to see if character is running or idle
	if velocity.length() > 0 && isAttacking == false:
		$AnimatedSprite2D.play("walk")
	if velocity.length() == 0 && isAttacking == false:
		$AnimatedSprite2D.play("idle")
	
	# Flip animation depending on direction
	if velocity.x !=0:
		if velocity.x > 0:
			$AnimatedSprite2D.flip_h = false
			$TookDamageSprite.flip_h = false
			$AttackArea/CollisionShape2D.position.x = 20
		else:
			$AnimatedSprite2D.flip_h = true
			$TookDamageSprite.flip_h = true
			$AttackArea/CollisionShape2D.position.x = -20
	
	if Input.is_action_just_pressed("Attack"):
		$AttackArea/CollisionShape2D.disabled = false
		$AnimatedSprite2D.play("attack")
		isAttacking = true
	
	# Check for direction to move
	get_input()
	move_and_slide()
	
	


func _on_animated_sprite_2d_animation_finished():
	if $AnimatedSprite2D.animation == "attack":
		$AttackArea/CollisionShape2D.disabled = true
		isAttacking = false

func playerGotHit(dmg):
	$AnimatedSprite2D.visible=false
	$TookDamageSprite.visible=true
	$Timer.start()
	$AnimatedSprite2D.visible=true
	GlobalVar.PlayerCurrentHealth-=dmg
	print(GlobalVar.PlayerCurrentHealth)
	if GlobalVar.PlayerCurrentHealth<=0:
		queue_free()

func _on_attack_area_body_entered(body: Node2D) -> void:
		var damage=GlobalVar.PlayerFinalDamage
		if (isAttacking==true and body.has_method("gotHit")):
			body.gotHit(damage)


func _on_timer_timeout() -> void:
	$TookDamageSprite.visible=false
