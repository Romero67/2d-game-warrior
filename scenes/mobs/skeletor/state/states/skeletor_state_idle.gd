extends SkeletorStateBase

var initialized: bool = false

func start() -> void:
	skeletor.play_animation(skeletor.animations_names.IDLE+skeletor.looking_at)
	$WalkTimer.start()

func on_process(delta) -> void:
	pass

func on_input(event) -> void:
	pass

func _on_view_enemy_body_entered(body: Node2D) -> void:
	if skeletor and body.is_in_group("player"):
		skeletor.target = body
		state_machine.change_to(skeletor.states_names.WALK)
	

func end() -> void:
	#prints("terminando estado idle")
	$WalkTimer.stop()

func _on_walk_timer_timeout() -> void:
	state_machine.change_to(skeletor.states_names.WALK)
