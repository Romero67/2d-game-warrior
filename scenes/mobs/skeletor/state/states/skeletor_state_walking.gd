extends SkeletorStateBase

@export var zone_attack: Area2D
var variation = 10
var go_to_position = null

func start() -> void:
	#prints("iniciandos estado walk")
	#go_to_position es una posicion random para que el esqueleto se mueva random si no tiene un target
	go_to_position = Vector2(
		randf_range(-variation, variation),
		randf_range(-variation, variation)
	)
	skeletor.play_animation(skeletor.animations_names.WALKING+skeletor.looking_at)
	#arranca el timer en caso de que el eskeleto no tenga timer
	$WalkStopTimer.start()

func on_process(delta: float) -> void:
	skeletor.play_animation(skeletor.animations_names.WALKING+skeletor.looking_at)
	
	#si no tengo target y no tengo posicion aleatoria entonces lo dejo al eskeleto en idle
	if !skeletor.target and !go_to_position:
		state_machine.change_to(skeletor.states_names.IDLE)

func on_physics_process(delta: float) -> void:
	if(skeletor.target):
		#si tengo target entonces que camine hacia el
		var direction = (skeletor.target.global_position - skeletor.global_position).normalized()
		
		skeletor.velocity = direction * skeletor.speed
		skeletor.move_and_slide()
	elif go_to_position:
		#si no tengo target pero si tengo posicion aleatoria entonces voy hacia ahi
		skeletor.velocity = go_to_position.normalized() * skeletor.speed
		skeletor.move_and_slide()

func end() -> void:
	#prints("terminando estado walk")
	$WalkStopTimer.stop()


func _on_walk_stop_timer_timeout() -> void:
	#se acabo el tiempo de caminar random, apago el timer y seteo la posicion en null
	$WalkStopTimer.stop()
	go_to_position = null


func _on_view_enemy_body_entered(body: Node2D) -> void:
	if skeletor and body.is_in_group("player"):
		skeletor.target = body


func _on_zone_attack_body_entered(body: Node2D) -> void:
	if skeletor and body.is_in_group("player"):
		state_machine.change_to(skeletor.states_names.ATTACKING)
	if skeletor and body.is_in_group("mob") and (skeletor.position - body.position) != Vector2.ZERO:
		body = body as MobSkeletor
		
#TODO: hay que ver para que los mobs sean inteligentes y no se atasquen entre ellos
