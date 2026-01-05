extends Area2D

@onready var gameManager: Node = $"../Node"
@onready var platform: StaticBody2D = $"../FakePlatform"
@onready var sensor: CollisionShape2D = $sensor
@onready var collision_shape_2d: CollisionShape2D = $"../FakePlatform/CollisionShape2D"


func _on_body_entered(body: Node2D) -> void:
	gameManager.testeColisao()
	var tween = create_tween()
	tween.tween_property(
		platform,
		"position:x",
		platform.position.x + 100,
		0.3
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	collision_shape_2d.disabled = false

	tween.finished.connect(queue_free)
