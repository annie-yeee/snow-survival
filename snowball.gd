extends Area2D

@export var speed: float = 600.0
var direction: Vector2 = Vector2.UP
var life_time: float = 2.0

func _physics_process(delta: float) -> void:
	position += direction * speed * delta
	life_time -= delta
	if life_time <= 0:
		queue_free()
