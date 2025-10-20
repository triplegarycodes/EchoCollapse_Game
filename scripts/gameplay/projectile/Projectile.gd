extends RigidBody3D
class_name Projectile

@export var speed: float = 120.0
@export var lifespan: float = 3.0
@export var damage: float = 20.0

var _age: float = 0.0

func _ready() -> void:
	freeze = false
	contact_monitor = true
	contacts_reported = 1

func launch(direction: Vector3) -> void:
	linear_velocity = direction.normalized() * speed

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	_age += state.step
	if _age >= lifespan:
		queue_free()

func _on_body_entered(body: Node) -> void:
	EventBus.emit_safe("damage_applied", [body, damage, {}])
	queue_free()
