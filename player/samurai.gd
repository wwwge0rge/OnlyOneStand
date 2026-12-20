extends CharacterBody2D

@onready var enemies: Node2D = $"../Enemies"
@onready var gettinghitsound: AudioStreamPlayer2D = $gettinghitsound
@onready var basic_attack: AudioStreamPlayer2D = $BasicAttack


const SPEED = 300.0
var isAttacking = false
var isDead = false
var isRewinding = false

func get_input():
	var input_direction = Input.get_vector("Left","Right","Up","Down")
	velocity = input_direction * SPEED

func _physics_process(_delta):
	#change scenary
	#if GlobalVar.Playerkills >=10:
	#	get_tree().paused = false
	#	get_tree().change_scene_to_file("res://scenes/second_scene.tscn")
	#	return
	
	if isDead: return
	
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
		basic_attack.play()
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
		
	if $AnimatedSprite2D.animation == "death" and not isRewinding:
		$"../UpgradeMenu".open_menu()

func playerGotHit(dmg):
	$AnimatedSprite2D.visible=false
	$TookDamageSprite.visible=true
	$Timer.start()
	$AnimatedSprite2D.visible=true
	GlobalVar.PlayerCurrentHealth-=dmg
	print(GlobalVar.PlayerCurrentHealth)
	gettinghitsound.play()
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
	
	for enemy in enemies.get_children():
		enemy.queue_free()
