extends CharacterBody2D


signal defeated


const SPRITE_FRAME_SIZE := Vector2(64.0, 64.0)
const ATTACK_HIT_FRAME := 6
const DIRECTION_ROWS := {
	"down": 0,
	"left": 1,
	"right": 2,
	"up": 3,
}
const IDLE_TEXTURE := preload(
	"res://Assets/Prototype/Slime/PNG/Slime1/With_shadow/Slime1_Idle_with_shadow.png"
)
const WALK_TEXTURE := preload(
	"res://Assets/Prototype/Slime/PNG/Slime1/With_shadow/Slime1_Walk_with_shadow.png"
)
const ATTACK_TEXTURE := preload(
	"res://Assets/Prototype/Slime/PNG/Slime1/With_shadow/Slime1_Attack_with_shadow.png"
)
const HURT_TEXTURE := preload(
	"res://Assets/Prototype/Slime/PNG/Slime1/With_shadow/Slime1_Hurt_with_shadow.png"
)
const DEATH_TEXTURE := preload(
	"res://Assets/Prototype/Slime/PNG/Slime1/With_shadow/Slime1_Death_with_shadow.png"
)


@export var movement_speed: float = 100.0
@export var detection_distance: float = 350.0
@export var stopping_distance: float = 32.0
@export var attack_damage: int = 1
@export var attack_interval: float = 1.0
@export var knockback_speed: float = 180.0
@export var knockback_duration: float = 0.12
@export_node_path("Node2D") var target_path: NodePath

@onready var target: Node2D = get_node_or_null(target_path) as Node2D
@onready var health_component: HealthComponent = $HealthComponent
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_timer: Timer = $AttackTimer
@onready var navigation_agent: NavigationAgent2D = $NavigationAgent2D
@onready var body_collision: CollisionShape2D = $CollisionShape2D
@onready var attack_area: Area2D = $AttackArea

var default_modulate: Color
var attack_target: Node2D
var last_movement_direction: Vector2 = Vector2.DOWN
var is_attacking: bool = false
var attack_has_hit: bool = false
var is_hurt: bool = false
var is_dead: bool = false
var knockback_direction: Vector2 = Vector2.ZERO
var knockback_time_remaining: float = 0.0
var damage_tween: Tween


func _ready() -> void:
	setup_sprite_animations()
	default_modulate = animated_sprite.modulate
	attack_timer.wait_time = attack_interval
	navigation_agent.target_desired_distance = stopping_distance
	navigation_agent.max_speed = movement_speed
	play_movement_animation(Vector2.ZERO)


func _physics_process(delta: float) -> void:
	if is_dead:
		velocity = Vector2.ZERO
		return

	if knockback_time_remaining > 0.0:
		knockback_time_remaining = maxf(knockback_time_remaining - delta, 0.0)
		velocity = knockback_direction * knockback_speed
		move_and_slide()
		if knockback_time_remaining == 0.0:
			velocity = Vector2.ZERO
		return

	if not is_instance_valid(target):
		velocity = Vector2.ZERO
		play_movement_animation(velocity)
		return
	if is_target_dead():
		velocity = Vector2.ZERO
		attack_timer.stop()
		play_movement_animation(velocity)
		return

	if (
		is_instance_valid(attack_target)
		and attack_timer.is_stopped()
		and not is_attacking
		and not is_hurt
	):
		start_attack()

	var distance_to_target := global_position.distance_to(target.global_position)

	if distance_to_target > detection_distance:
		velocity = Vector2.ZERO
	elif distance_to_target > stopping_distance:
		navigation_agent.target_position = target.global_position
		var next_path_position := navigation_agent.get_next_path_position()
		var direction := global_position.direction_to(next_path_position)
		velocity = direction * movement_speed
		if direction != Vector2.ZERO:
			last_movement_direction = direction
	else:
		velocity = Vector2.ZERO

	move_and_slide()
	play_movement_animation(velocity)


func setup_sprite_animations() -> void:
	var sprite_frames := SpriteFrames.new()
	sprite_frames.remove_animation("default")
	add_directional_animations(sprite_frames, "idle", IDLE_TEXTURE, 6.0)
	add_directional_animations(sprite_frames, "walk", WALK_TEXTURE, 10.0)
	add_directional_animations(sprite_frames, "attack", ATTACK_TEXTURE, 12.0, false)
	add_directional_animations(sprite_frames, "hurt", HURT_TEXTURE, 12.0, false)
	add_directional_animations(sprite_frames, "death", DEATH_TEXTURE, 10.0, false)
	animated_sprite.sprite_frames = sprite_frames


func add_directional_animations(
	sprite_frames: SpriteFrames,
	state_name: String,
	texture: Texture2D,
	frames_per_second: float,
	should_loop: bool = true
) -> void:
	for direction: String in DIRECTION_ROWS:
		var animation_name := "%s_%s" % [state_name, direction]
		var frame_count := get_occupied_frame_count(
			texture,
			DIRECTION_ROWS[direction]
		)
		sprite_frames.add_animation(animation_name)
		sprite_frames.set_animation_speed(animation_name, frames_per_second)
		sprite_frames.set_animation_loop(animation_name, should_loop)

		for frame_index in frame_count:
			var frame_texture := AtlasTexture.new()
			frame_texture.atlas = texture
			frame_texture.region = Rect2(
				frame_index * SPRITE_FRAME_SIZE.x,
				DIRECTION_ROWS[direction] * SPRITE_FRAME_SIZE.y,
				SPRITE_FRAME_SIZE.x,
				SPRITE_FRAME_SIZE.y
			)
			sprite_frames.add_frame(animation_name, frame_texture)


func get_occupied_frame_count(texture: Texture2D, row: int) -> int:
	var image := texture.get_image()
	var column_count := int(texture.get_width() / SPRITE_FRAME_SIZE.x)
	var occupied_frame_count := 0

	for frame_index in column_count:
		var frame_has_visible_pixel := false
		var start_x := int(frame_index * SPRITE_FRAME_SIZE.x)
		var start_y := int(row * SPRITE_FRAME_SIZE.y)

		for y in range(start_y, start_y + int(SPRITE_FRAME_SIZE.y)):
			for x in range(start_x, start_x + int(SPRITE_FRAME_SIZE.x)):
				if image.get_pixel(x, y).a > 0.0:
					frame_has_visible_pixel = true
					break
			if frame_has_visible_pixel:
				break

		if frame_has_visible_pixel:
			occupied_frame_count = frame_index + 1

	return maxi(occupied_frame_count, 1)


func play_movement_animation(movement: Vector2) -> void:
	if is_dead or is_hurt or is_attacking:
		return

	var state_name := "walk" if movement != Vector2.ZERO else "idle"
	var animation_name := "%s_%s" % [
		state_name,
		get_direction_name(last_movement_direction),
	]
	if animated_sprite.animation != animation_name:
		animated_sprite.play(animation_name)


func get_direction_name(direction: Vector2) -> String:
	if absf(direction.x) > absf(direction.y):
		return "right" if direction.x > 0.0 else "left"
	return "down" if direction.y > 0.0 else "up"


func is_target_dead() -> bool:
	return bool(target.get("is_dead"))


func take_damage(damage: int) -> void:
	health_component.take_damage(damage)


func _on_health_component_damaged(_damage: int) -> void:
	flash_on_hit()
	is_attacking = false
	is_hurt = true
	start_knockback()
	animated_sprite.play("hurt_%s" % get_direction_name(last_movement_direction))


func _on_health_component_died() -> void:
	is_dead = true
	is_hurt = false
	is_attacking = false
	knockback_time_remaining = 0.0
	velocity = Vector2.ZERO
	attack_target = null
	attack_timer.stop()
	body_collision.set_deferred("disabled", true)
	attack_area.set_deferred("monitoring", false)
	defeated.emit()
	if is_instance_valid(damage_tween):
		damage_tween.kill()
	animated_sprite.modulate = default_modulate
	animated_sprite.play("death_%s" % get_direction_name(last_movement_direction))


func start_knockback() -> void:
	if not is_instance_valid(target):
		return

	knockback_direction = target.global_position.direction_to(global_position)
	if knockback_direction == Vector2.ZERO:
		knockback_direction = -last_movement_direction
	knockback_time_remaining = knockback_duration


func flash_on_hit() -> void:
	if is_instance_valid(damage_tween):
		damage_tween.kill()

	animated_sprite.modulate = Color.WHITE

	damage_tween = create_tween()
	damage_tween.tween_property(animated_sprite, "modulate", default_modulate, 0.1)


func _on_attack_area_body_entered(body: Node2D) -> void:
	if body != target or not body.has_method("take_damage"):
		return

	attack_target = body
	if attack_timer.is_stopped() and not is_attacking and not is_hurt:
		start_attack()


func _on_attack_area_body_exited(body: Node2D) -> void:
	if body != attack_target:
		return

	attack_target = null
	attack_timer.stop()


func _on_attack_timer_timeout() -> void:
	if not is_instance_valid(attack_target):
		return

	start_attack()


func start_attack() -> void:
	if not is_instance_valid(attack_target) or is_dead:
		return

	var attack_direction := global_position.direction_to(attack_target.global_position)
	if attack_direction != Vector2.ZERO:
		last_movement_direction = attack_direction
	is_attacking = true
	attack_has_hit = false
	animated_sprite.play("attack_%s" % get_direction_name(last_movement_direction))


func deal_attack_damage() -> void:
	if not is_instance_valid(attack_target) or is_dead:
		return

	attack_target.call("take_damage", attack_damage)


func _on_animated_sprite_2d_animation_finished() -> void:
	if is_dead:
		queue_free()
		return

	if is_hurt:
		is_hurt = false
		if is_instance_valid(attack_target):
			attack_timer.start()
	elif is_attacking:
		is_attacking = false
		if is_instance_valid(attack_target):
			attack_timer.start()

	play_movement_animation(velocity)


func _on_animated_sprite_2d_frame_changed() -> void:
	if not is_attacking or attack_has_hit:
		return
	if animated_sprite.frame != ATTACK_HIT_FRAME:
		return

	attack_has_hit = true
	deal_attack_damage()
