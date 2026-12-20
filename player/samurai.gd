extends CharacterBody2D

@onready var enemies: Node2D = $"../Enemies"

@export var footstep_interval: float = 0.35
var footstep_timer: float = 0.0

const SPEED = 300.0
var isAttacking = false
var isDead = false
var isRewinding = false

func get_input():
	var input_direction = Input.get_vector("Left","Right","Up","Down")
	velocity = input_direction * SPEED

func _physics_process(_delta):
	if isDead: return
	
	# Check to see if character is running or idle
	if velocity.length() > 0 and not isAttacking:
		$AnimatedSprite2D.play("walk")
		footstep_timer -= _delta
		if footstep_timer <= 0:
			$SFX/FootstepsSFX.play()
			footstep_timer = footstep_interval
	else:
		footstep_timer = 0.0
			
	if velocity.length() == 0 and not isAttacking:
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
	
	if Input.is_action_just_pressed("Attack") and not isAttacking:
		$AttackArea/CollisionShape2D.disabled = false
		$AnimatedSprite2D.play("attack")
		$SFX/AttackSFX.play()
		isAttacking = true
	
	# Check for direction to move
	get_input()
	move_and_slide()
	
	


func _on_animated_sprite_2d_animation_finished():
	if $AnimatedSprite2D.animation == "attack":
		$AttackArea/CollisionShape2D.disabled = true
		isAttacking = false
		
	if $AnimatedSprite2D.animation == "death" and not isRewinding:
		$"../UpgradeMenu".open_menu()

func playerGotHit(dmg):
	$SFX/HitSFX.play()
	$AnimatedSprite2D.visible=false
	$TookDamageSprite.visible=true
	$Timer.start()
	$AnimatedSprite2D.visible=true
	GlobalVar.PlayerCurrentHealth-=dmg
	print(GlobalVar.PlayerCurrentHealth)
	if GlobalVar.PlayerCurrentHealth<=0 and not isDead:
		die()

func _on_attack_area_body_entered(body: Node2D) -> void:
		var damage=GlobalVar.get_final_damage()
		if (isAttacking==true and body.has_method("gotHit")):
			body.gotHit(damage)


func _on_timer_timeout() -> void:
	$TookDamageSprite.visible=false

func die():
	GlobalVar.PlayerCurrentHealth = 0
	velocity = Vector2.ZERO
	isDead = true
	$AnimatedSprite2D.play("death")
	$SFX/DeathSFX.play()
	
	for enemy in enemies.get_children():
		enemy.die()
