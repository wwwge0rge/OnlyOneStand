extends CharacterBody2D

const DamageNumber = preload("res://scenes/DamageNumber.tscn")

@onready var target_body: StaticBody2D = get_parent().get_parent().get_node_or_null("Totem") as StaticBody2D
@onready var player_node:CharacterBody2D=get_parent().get_parent().get_node("Samurai")

var damage=2
var player_in_hitbox:bool=false
var speed:float = 60
var InEnemyRange:bool=false 
var direction 
var maxHealth=100
var currentHealth=maxHealth

func _physics_process(delta: float) -> void:
	$BasicEnemyAnimation.play()
	if InEnemyRange:
		direction = (player_node.global_position-global_position).normalized()
	else:
		direction = (target_body.global_position-global_position).normalized()
	velocity =lerp(velocity ,direction *speed ,8.5*delta) 
	
	move_and_slide()
	
	if direction.x > 0:
		$BasicEnemyAnimation.flip_h = false
	else:
		$BasicEnemyAnimation.flip_h = true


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
		queue_free()


func _on_hitbox_detection_body_entered(body: Node2D) -> void:
	if body == player_node:
		player_in_hitbox = true
		attack(body,damage)
		$Timer.start()

func _on_hitbox_detection_body_exited(body: Node2D) -> void:
	if body == player_node:
		player_in_hitbox = false
		$Timer.stop()

func _on_timer_timeout() -> void:
	if player_in_hitbox:
		attack(player_node,damage)

func attack(body,dmg) -> void:
	print("enemy attack")
	body.playerGotHit(dmg)
	$BasicEnemyAnimation.play("attack")
	
