extends SkeletorStateBase

func start() -> void:
	skeletor.play_animation(skeletor.animations_names.ATTACKING+skeletor.looking_at)

func on_process(delta: float) -> void:
	if !skeletor.target:
		state_machine.change_to(skeletor.states_names.IDLE)

func _on_zone_attack_body_exited(body: Node2D) -> void:
	if skeletor and body.is_in_group("player"):
		state_machine.change_to(skeletor.states_names.WALK)
