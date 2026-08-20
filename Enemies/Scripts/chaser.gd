extends CharacterBody2D


signal defeated


@export var movement_speed: float = 100.0
@export var detection_distance: float = 350.0
@export var stopping_distance: float = 50.0
@export var attack_damage: int = 1
@export var attack_interval: float = 1.0
@export_node_path("Node2D") var target_path: NodePath

@onready var target: Node2D = get_node_or_null(target_path) as Node2D
@onready var health_component: HealthComponent = $HealthComponent
@onready var color_rect: ColorRect = $ColorRect
@onready var attack_timer: Timer = $AttackTimer
@onready var navigation_agent: NavigationAgent2D = $NavigationAgent2D

var default_color: Color
var attack_target: Node2D


func _ready() -> void:
	default_color = color_rect.color
	attack_timer.wait_time = attack_interval
	navigation_agent.target_desired_distance = stopping_distance
	navigation_agent.max_speed = movement_speed


func _physics_process(_delta: float) -> void:
	if not is_instance_valid(target):
		velocity = Vector2.ZERO
		return
	if is_target_dead():
		velocity = Vector2.ZERO
		attack_timer.stop()
		return

	if is_instance_valid(attack_target) and attack_timer.is_stopped():
		attack_timer.start()

	var distance_to_target := global_position.distance_to(target.global_position)

	if distance_to_target > detection_distance:
		velocity = Vector2.ZERO
	elif distance_to_target > stopping_distance:
		navigation_agent.target_position = target.global_position
		var next_path_position := navigation_agent.get_next_path_position()
		var direction := global_position.direction_to(next_path_position)
		velocity = direction * movement_speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()


func is_target_dead() -> bool:
	return bool(target.get("is_dead"))


func take_damage(damage: int) -> void:
	health_component.take_damage(damage)


func _on_health_component_damaged(_damage: int) -> void:
	flash_on_hit()


func _on_health_component_died() -> void:
	defeated.emit()
	queue_free()


func flash_on_hit() -> void:
	color_rect.color = Color.WHITE

	var tween := create_tween()
	tween.tween_property(color_rect, "color", default_color, 0.1)


func _on_attack_area_body_entered(body: Node2D) -> void:
	if body != target or not body.has_method("take_damage"):
		return

	attack_target = body
	deal_attack_damage()
	attack_timer.start()


func _on_attack_area_body_exited(body: Node2D) -> void:
	if body != attack_target:
		return

	attack_target = null
	attack_timer.stop()


func _on_attack_timer_timeout() -> void:
	if not is_instance_valid(attack_target):
		attack_timer.stop()
		return

	deal_attack_damage()


func deal_attack_damage() -> void:
	attack_target.call("take_damage", attack_damage)
