extends CharacterBody2D

const DamageNumber = preload("res://scenes/DamageNumber.tscn")

@onready var target_body: StaticBody2D = get_parent().get_parent().get_node_or_null("Totem") as StaticBody2D
@onready var player_node:CharacterBody2D=get_parent().get_parent().get_node("Samurai")

var damage=30
var player_in_hitbox:bool=false
var speed:float = 35
var InEnemyRange:bool=false 
var direction 
var maxHealth=300
var currentHealth=maxHealth
var isAttacking = false
var isDead = false
var canDealDamage = true
var totem_in_hitbox: bool = false

func _physics_process(delta: float) -> void:
	if isDead: return
	
	#if isAttacking:
		#velocity = Vector2.ZERO
		#move_and_slide()
		#sdreturn
	
	if velocity.length() > 0 and not isAttacking:
		$BasicEnemyAnimation.play("walk")
	elif velocity.length() == 0 and not isAttacking:
		$BasicEnemyAnimation.play("idle")
		
	if InEnemyRange:
		direction = (player_node.global_position-global_position).normalized()
	else:
		direction = (target_body.global_position-global_position).normalized()
	velocity =lerp(velocity ,direction *speed ,8.5*delta) 
	
	move_and_slide()
	
	if direction.x > 0:
		$BasicEnemyAnimation.flip_h = false
		$hitboxDetection/EnemyHitBox.position.x = 30
	else:
		$BasicEnemyAnimation.flip_h = true
		$hitboxDetection/EnemyHitBox.position.x = -30


func _on_detection_area_body_entered(body: Node2D) -> void:
	if(body==player_node):
		print("player detected")
		InEnemyRange=true


func _on_detection_area_body_exited(body: Node2D) -> void:
	if(body==player_node):
		print("player got away")
		InEnemyRange=false



func gotHit(damage):
	print("gotten hit")
	
	var number = DamageNumber.instantiate()
	get_tree().current_scene.add_child(number)
	number.global_position = global_position + Vector2(0,-30)
	number.show_damage(damage)
	currentHealth-=damage
	print(currentHealth)
	if currentHealth<=0:
		die()


func _on_hitbox_detection_body_entered(body: Node2D) -> void:
	if body == player_node:
		player_in_hitbox = true
		attack(body,damage)
	elif body == target_body:
		totem_in_hitbox = true
		attack(body,damage)

func _on_hitbox_detection_body_exited(body: Node2D) -> void:
	if body == player_node:
		player_in_hitbox = false
		$Timer.stop()
	elif body == target_body:
		totem_in_hitbox = false
		$Timer.stop()

func attack(body,dmg) -> void:
	if isAttacking or isDead: return
	
	isAttacking = true
	canDealDamage = false
	
	$BasicEnemyAnimation.play("attack")
	
	await get_tree().create_timer(1.0).timeout
	$SFX/AttackSFX.play()
	print("enemy attack")
	
	await get_tree().create_timer(0.45).timeout
	
	if isDead: return
	
	if player_in_hitbox and body == player_node:
		canDealDamage = true
		body.playerGotHit(dmg)
	elif totem_in_hitbox and body == target_body:
		canDealDamage = true
		target_body.take_damage(dmg)
	
	canDealDamage = false
	
	await $BasicEnemyAnimation.animation_finished
	
	isAttacking = false
	
	if player_in_hitbox or totem_in_hitbox:
		$Timer.start()
	
func die():
	if isDead: return
	
	currentHealth = 0
	velocity = Vector2.ZERO
	isDead = true
	$BasicEnemyAnimation.play("death")
	$SFX/DeathSFX.play()
	await $BasicEnemyAnimation.animation_finished
	queue_free()

func _on_timer_timeout() -> void:
	if player_in_hitbox and not isAttacking and not isDead:
		attack(player_node, damage)
	elif totem_in_hitbox and not isAttacking and not isDead:
		attack(target_body, damage)
