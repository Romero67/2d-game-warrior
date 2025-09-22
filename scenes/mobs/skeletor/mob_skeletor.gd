class_name MobSkeletor extends CharacterBody2D

var target: Player = null
var animations_names: SkeletorAnimationsNames = SkeletorAnimationsNames.new()
var looking_at: String = SkeletorLookingAt.RIGHT
var states_names: SkeletorStatesNames = SkeletorStatesNames.new()
@onready var animated_sprite = $AnimatedSprite2D
@export var speed: float = 50.0
@export var collision_body: CollisionShape2D

func _process(delta: float) -> void:
	verify_animation_looking(velocity)

func _physics_process(delta: float) -> void:
	pass

func verify_animation_looking(direction: Vector2) -> void:
	 #Verificamos si el movimiento es más horizontal o vertical
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			looking_at = SkeletorLookingAt.RIGHT
		else:
			looking_at = SkeletorLookingAt.LEFT
	else:
		if direction.y > 0:
			looking_at = SkeletorLookingAt.DOWN
		else:
			looking_at = SkeletorLookingAt.UP

func play_animation(animation: String) -> void:
	animated_sprite.play(animation)
