extends CharacterBody2D

const SNOWBALL_SCENE = preload("res://snowball.tscn")
const BODY_RADIUS: float = 60.0  # player.tscn의 충돌 원 반지름과 같은 값

@export var speed: float = 300.0
@export var fire_interval: float = 0.5

var last_direction: Vector2 = Vector2.UP
var fire_timer: float = 0.0

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()

	var margin := Vector2(BODY_RADIUS, BODY_RADIUS)
	position = position.clamp(margin, get_viewport_rect().size - margin)

	if direction != Vector2.ZERO:
		last_direction = direction.normalized()

	fire_timer += delta
	if fire_timer >= fire_interval:
		fire_timer = 0.0
		shoot()

func shoot() -> void:
	var snowball = SNOWBALL_SCENE.instantiate()
	snowball.direction = last_direction
	get_tree().current_scene.add_child(snowball)
	snowball.global_position = global_position
