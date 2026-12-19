extends CharacterBody2D

@onready var player_node:CharacterBody2D=get_parent().get_node("Samurai")

var speed:float = 60
var InEnemyRange:bool=false 

func _physics_process(delta: float) -> void:
	if InEnemyRange:
		var direction = (player_node.global_position-global_position).normalized()
		velocity =lerp(velocity ,direction *speed ,8.5*delta) 
		move_and_slide()
		if direction.x > 0:
			$Sprite2D.flip_h = false
		else:
			$Sprite2D.flip_h = true


func _on_detection_area_body_entered(body: Node2D) -> void:
	if(body==player_node):
		print("player detected")
		InEnemyRange=true


func _on_detection_area_body_exited(body: Node2D) -> void:
	if(body==player_node):
		print("player got away")
		InEnemyRange=false



func _on_hitbox_attack_body_entered(body: Node2D) -> void:
	if(body==player_node):
		print("enemy attack")
