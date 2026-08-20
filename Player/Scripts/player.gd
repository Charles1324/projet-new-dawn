extends CharacterBody2D


signal stamina_changed(current_stamina: float, max_stamina: float)


@export var movement_speed: float = 300.0
@export var attack_damage: int = 1
@export var max_stamina: float = 100.0
@export var stamina_consumption: float = 30.0
@export var stamina_regeneration: float = 20.0
@export var sprint_speed_multiplier: float = 1.5
@export var dodge_cost: float = 25.0
@export var dodge_speed: float = 900.0
@export var dodge_duration: float = 0.2
@export var dodge_cooldown: float = 0.5

@onready var attack_area: Area2D = $AttackArea
@onready var attack_indicator: ColorRect = $AttackArea/AttackIndicator
@onready var attack_timer: Timer = $AttackTimer
@onready var health_component: HealthComponent = $HealthComponent
@onready var color_rect: ColorRect = $ColorRect
@onready var respawn_timer: Timer = $RespawnTimer

var default_color: Color
var is_dead: bool = false
var damage_tween: Tween
var spawn_position: Vector2
var current_stamina: float
var last_movement_direction: Vector2 = Vector2.DOWN
var dodge_direction: Vector2
var dodge_time_remaining: float = 0.0
var dodge_cooldown_remaining: float = 0.0
var is_dodging: bool = false


func _ready() -> void:
	default_color = color_rect.color
	spawn_position = global_position
	current_stamina = max_stamina
	stamina_changed.emit(current_stamina, max_stamina)


func _physics_process(delta: float) -> void:
	if is_dead:
		velocity = Vector2.ZERO
		return

	if is_dodging:
		handle_dodge(delta)
		if move_and_slide():
			finish_dodge()
		return

	dodge_cooldown_remaining = maxf(dodge_cooldown_remaining - delta, 0.0)
	if try_start_dodge():
		if move_and_slide():
			finish_dodge()
		return

	handle_movement(delta)
	handle_attack()
	move_and_slide()


func handle_movement(delta: float) -> void:
	var input_direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	if input_direction != Vector2.ZERO:
		last_movement_direction = input_direction.normalized()

	var current_speed := movement_speed
	var is_sprinting := (
		input_direction != Vector2.ZERO
		and Input.is_action_pressed("sprint")
		and current_stamina > 0.0
	)

	if is_sprinting:
		current_speed *= sprint_speed_multiplier
		set_stamina(maxf(
			current_stamina - stamina_consumption * delta,
			0.0
		))
	elif not Input.is_action_pressed("sprint"):
		set_stamina(minf(
			current_stamina + stamina_regeneration * delta,
			max_stamina
		))

	velocity = input_direction * current_speed


func try_start_dodge() -> bool:
	if not Input.is_action_just_pressed("dodge"):
		return false
	if current_stamina < dodge_cost or dodge_cooldown_remaining > 0.0:
		return false

	var input_direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	if input_direction != Vector2.ZERO:
		last_movement_direction = input_direction.normalized()

	dodge_direction = last_movement_direction
	set_stamina(current_stamina - dodge_cost)
	dodge_time_remaining = dodge_duration
	dodge_cooldown_remaining = dodge_cooldown
	is_dodging = true
	velocity = dodge_direction * dodge_speed
	return true


func handle_dodge(delta: float) -> void:
	velocity = dodge_direction * dodge_speed
	dodge_time_remaining -= delta

	if dodge_time_remaining <= 0.0:
		finish_dodge()


func finish_dodge() -> void:
	is_dodging = false
	dodge_time_remaining = 0.0
	velocity = Vector2.ZERO


func set_stamina(new_stamina: float) -> void:
	var clamped_stamina := clampf(new_stamina, 0.0, max_stamina)
	if is_equal_approx(current_stamina, clamped_stamina):
		return

	current_stamina = clamped_stamina
	stamina_changed.emit(current_stamina, max_stamina)


func handle_attack() -> void:
	if not Input.is_action_just_pressed("attack"):
		return

	attack_area.rotation = get_attack_direction().angle()
	attack_area.monitoring = true
	attack_indicator.visible = true
	attack_timer.start()


func get_attack_direction() -> Vector2:
	var controller_aim := Input.get_vector(
		"aim_left",
		"aim_right",
		"aim_up",
		"aim_down"
	)
	if controller_aim != Vector2.ZERO:
		return controller_aim.normalized()

	return global_position.direction_to(get_global_mouse_position())


func _on_attack_timer_timeout() -> void:
	attack_area.monitoring = false
	attack_indicator.visible = false


func _on_attack_area_body_entered(body: Node2D) -> void:
	if body == self:
		return

	if body.has_method("take_damage"):
		body.call("take_damage", attack_damage)


func take_damage(damage: int) -> void:
	if is_dodging:
		return

	health_component.take_damage(damage)


func _on_health_component_damaged(_damage: int) -> void:
	color_rect.color = Color.WHITE

	damage_tween = create_tween()
	damage_tween.tween_property(color_rect, "color", default_color, 0.1)


func _on_health_component_died() -> void:
	is_dead = true
	is_dodging = false
	velocity = Vector2.ZERO
	attack_area.set_deferred("monitoring", false)
	attack_indicator.visible = false
	attack_timer.stop()
	if is_instance_valid(damage_tween):
		damage_tween.kill()
	color_rect.color = Color(0.25, 0.25, 0.25, 1.0)
	respawn_timer.start()


func _on_respawn_timer_timeout() -> void:
	global_position = spawn_position
	health_component.reset_health()
	set_stamina(max_stamina)
	dodge_time_remaining = 0.0
	dodge_cooldown_remaining = 0.0
	is_dead = false
	is_dodging = false
	velocity = Vector2.ZERO
	color_rect.color = default_color
