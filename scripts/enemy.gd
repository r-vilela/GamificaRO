extends CharacterBody2D

var speed : int = 40
var player_chase : bool = false
var player : Node2D = null

var health : int = 100
var player_range : bool = false
var take_damage : bool = true

func _physics_process(delta: float) -> void:
	deal_with_damage()
	
	if player_chase:
		position += (player.position - position)/speed
		$AnimatedSprite2D.play("walk")
		if (player.position.x - position.x) < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	else:
		$AnimatedSprite2D.play("idle")

func _on_detection_area_body_entered(body: Node2D) -> void:
	player = body
	player_chase = true


func _on_detection_area_body_exited(body: Node2D) -> void:
	player = null
	player_chase = false

func enemy() -> void:
	pass


func _on_enemy_hitbox_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_range = true


func _on_enemy_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_range = false

func deal_with_damage() -> void:
	if player_range and global.player_current_attack == true:
		if take_damage == true:
			health = health - 20
			$TakeDamageCoolDown.start()
			take_damage = false
			print("slime health = ", health)
			if health <= 0:
				self.queue_free()


func _on_take_damage_cool_down_timeout() -> void:
	take_damage = true
