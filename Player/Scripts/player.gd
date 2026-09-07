extends CharacterBody2D


signal stamina_changed(current_stamina: float, max_stamina: float)


const SPRITE_FRAME_SIZE := Vector2(64.0, 64.0)
const GROUND_ITEM_SCENE := preload("res://Items/ground_item.tscn")
const DIRECTION_ROWS := {
	"down": 0,
	"left": 1,
	"right": 2,
	"up": 3,
}
const ATTACK_HIT_FRAMES := {
	"attack": 4,
	"walk_attack": 2,
	"run_attack": 4,
}
const IDLE_TEXTURE := preload(
	"res://Assets/Prototype/Charactere/PNG/Sword/With_shadow/Sword_Idle_with_shadow.png"
)
const WALK_TEXTURE := preload(
	"res://Assets/Prototype/Charactere/PNG/Sword/With_shadow/Sword_Walk_with_shadow.png"
)
const RUN_TEXTURE := preload(
	"res://Assets/Prototype/Charactere/PNG/Sword/With_shadow/Sword_Run_with_shadow.png"
)
const ATTACK_TEXTURE := preload(
	"res://Assets/Prototype/Charactere/PNG/Sword/With_shadow/Sword_attack_with_shadow.png"
)
const WALK_ATTACK_TEXTURE := preload(
	"res://Assets/Prototype/Charactere/PNG/Sword/With_shadow/Sword_Walk_Attack_with_shadow.png"
)
const RUN_ATTACK_TEXTURE := preload(
	"res://Assets/Prototype/Charactere/PNG/Sword/With_shadow/Sword_Run_Attack_with_shadow.png"
)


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
@export var attack_camera_shake_strength: float = 3.0
@export var damage_camera_shake_strength: float = 5.0
@export var camera_shake_duration: float = 0.1

@onready var attack_area: Area2D = $AttackArea
@onready var attack_timer: Timer = $AttackTimer
@onready var health_component: HealthComponent = $HealthComponent
@onready var inventory: Inventory = $Inventory
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var camera: Camera2D = $Camera2D
@onready var respawn_timer: Timer = $RespawnTimer
@onready var sword_whoosh_audio: AudioStreamPlayer2D = $SwordWhooshAudio
@onready var sword_hit_audio: AudioStreamPlayer2D = $SwordHitAudio

var default_modulate: Color
var is_dead: bool = false
var damage_tween: Tween
var spawn_position: Vector2
var current_stamina: float
var last_movement_direction: Vector2 = Vector2.DOWN
var dodge_direction: Vector2
var dodge_time_remaining: float = 0.0
var dodge_cooldown_remaining: float = 0.0
var is_dodging: bool = false
var is_attacking: bool = false
var attack_hit_frame: int = 0
var attack_has_hit: bool = false
var camera_shake_tween: Tween


func _ready() -> void:
	setup_sprite_animations()
	default_modulate = animated_sprite.modulate
	spawn_position = global_position
	current_stamina = max_stamina
	stamina_changed.emit(current_stamina, max_stamina)
	play_movement_animation(Vector2.ZERO, false)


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
	play_movement_animation(velocity, velocity.length() > movement_speed)


func setup_sprite_animations() -> void:
	var sprite_frames := SpriteFrames.new()
	sprite_frames.remove_animation("default")
	add_directional_animations(sprite_frames, "idle", IDLE_TEXTURE, 6.0)
	add_directional_animations(sprite_frames, "walk", WALK_TEXTURE, 10.0)
	add_directional_animations(sprite_frames, "run", RUN_TEXTURE, 12.0)
	add_directional_animations(sprite_frames, "attack", ATTACK_TEXTURE, 16.0, false)
	add_directional_animations(
		sprite_frames,
		"walk_attack",
		WALK_ATTACK_TEXTURE,
		12.0,
		false
	)
	add_directional_animations(
		sprite_frames,
		"run_attack",
		RUN_ATTACK_TEXTURE,
		16.0,
		false
	)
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


func play_movement_animation(movement: Vector2, is_sprinting: bool) -> void:
	if is_attacking:
		return

	var direction_name := get_direction_name(last_movement_direction)
	var state_name := "idle"
	if movement != Vector2.ZERO:
		state_name = "run" if is_sprinting or is_dodging else "walk"

	var animation_name := "%s_%s" % [state_name, direction_name]
	if animated_sprite.animation != animation_name:
		animated_sprite.play(animation_name)


func get_direction_name(direction: Vector2) -> String:
	if absf(direction.x) > absf(direction.y):
		return "right" if direction.x > 0.0 else "left"
	return "down" if direction.y > 0.0 else "up"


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
	play_movement_animation(velocity, true)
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


func drop_inventory_item(slot_index: int, amount: int = 1) -> String:
	if is_dead or health_component.current_health <= 0:
		return "Impossible de déposer un objet après la mort."
	var item := inventory.get_item(slot_index)
	if item == null or inventory.get_quantity(slot_index) <= 0:
		return "Sélectionne un objet."
	if amount < 1 or amount > inventory.get_quantity(slot_index):
		return "Quantité indisponible."
	var world := get_parent() as Node2D
	if world == null:
		return "Impossible de déposer un objet ici."
	var ground_item := GROUND_ITEM_SCENE.instantiate() as GroundItem
	ground_item.item_data = item
	ground_item.quantity = amount
	# Le centre de la collision se trouve aux pieds, dans l’espace occupé par le joueur.
	ground_item.position = world.to_local($CollisionShape2D.global_position)
	world.add_child(ground_item)
	if not inventory.remove_item(slot_index, amount):
		ground_item.queue_free()
		return "Cet objet n’est plus disponible."
	return "Déposé : %s × %d." % [item.display_name, amount]


func use_inventory_item(slot_index: int) -> String:
	if is_dead or health_component.current_health <= 0:
		return "Impossible d’utiliser un objet après la mort."
	var item := inventory.get_item(slot_index)
	if item == null or inventory.get_quantity(slot_index) <= 0:
		return "Sélectionne un objet."
	if item.healing_amount <= 0:
		return "Cet objet ne peut pas être utilisé pour le moment."
	if health_component.current_health >= health_component.max_health:
		return "Vie déjà pleine."
	if not inventory.remove_item(slot_index):
		return "Cet objet n’est plus disponible."
	var restored := health_component.heal(item.healing_amount)
	return "+%d PV" % restored


func restore_resources() -> void:
	health_component.reset_health()
	set_stamina(max_stamina)


func handle_attack() -> void:
	if is_attacking:
		return

	var controller_attack_pressed := Input.is_action_just_pressed("controller_attack")
	if not controller_attack_pressed and not Input.is_action_just_pressed("attack"):
		return

	var attack_direction := (
		get_controller_attack_direction()
		if controller_attack_pressed
		else get_attack_direction()
	)
	attack_area.rotation = attack_direction.angle()
	attack_area.monitoring = false
	attack_timer.stop()
	play_attack_animation(attack_direction)


func play_attack_animation(attack_direction: Vector2) -> void:
	var state_name := "attack"
	if velocity != Vector2.ZERO:
		state_name = (
			"run_attack"
			if velocity.length() > movement_speed
			else "walk_attack"
		)

	is_attacking = true
	attack_hit_frame = ATTACK_HIT_FRAMES[state_name]
	attack_has_hit = false
	var direction_name := get_direction_name(attack_direction)
	animated_sprite.play("%s_%s" % [state_name, direction_name])
	sword_whoosh_audio.play()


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


func get_controller_attack_direction() -> Vector2:
	var controller_aim := Input.get_vector(
		"aim_left",
		"aim_right",
		"aim_up",
		"aim_down"
	)
	if controller_aim != Vector2.ZERO:
		return controller_aim.normalized()

	var controller_movement := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	if controller_movement != Vector2.ZERO:
		return controller_movement.normalized()

	return last_movement_direction


func _on_attack_timer_timeout() -> void:
	attack_area.monitoring = false


func _on_animated_sprite_2d_animation_finished() -> void:
	if not is_attacking:
		return

	is_attacking = false
	play_movement_animation(velocity, velocity.length() > movement_speed)


func _on_animated_sprite_2d_frame_changed() -> void:
	if not is_attacking or attack_has_hit:
		return
	if animated_sprite.frame != attack_hit_frame:
		return

	attack_has_hit = true
	attack_area.monitoring = true
	attack_timer.start()


func _on_attack_area_body_entered(body: Node2D) -> void:
	if body == self:
		return

	if body.has_method("take_damage"):
		body.call("take_damage", attack_damage)
		sword_hit_audio.play()
		shake_camera(attack_camera_shake_strength)


func take_damage(damage: int) -> void:
	if is_dodging:
		return

	health_component.take_damage(damage)


func _on_health_component_damaged(_damage: int) -> void:
	animated_sprite.modulate = Color(1.0, 0.35, 0.35, 1.0)
	shake_camera(damage_camera_shake_strength)

	damage_tween = create_tween()
	damage_tween.tween_property(animated_sprite, "modulate", default_modulate, 0.1)


func shake_camera(strength: float) -> void:
	if strength <= 0.0 or camera_shake_duration <= 0.0:
		return
	if is_instance_valid(camera_shake_tween):
		camera_shake_tween.kill()

	var step_duration := camera_shake_duration / 4.0
	camera.offset = Vector2.ZERO
	camera_shake_tween = create_tween()
	camera_shake_tween.tween_property(
		camera,
		"offset",
		Vector2(strength, -strength),
		step_duration
	)
	camera_shake_tween.tween_property(
		camera,
		"offset",
		Vector2(-strength, strength),
		step_duration
	)
	camera_shake_tween.tween_property(
		camera,
		"offset",
		Vector2(strength * 0.5, strength * 0.5),
		step_duration
	)
	camera_shake_tween.tween_property(
		camera,
		"offset",
		Vector2.ZERO,
		step_duration
	)


func _on_health_component_died() -> void:
	is_dead = true
	is_dodging = false
	is_attacking = false
	velocity = Vector2.ZERO
	attack_area.set_deferred("monitoring", false)
	attack_timer.stop()
	if is_instance_valid(damage_tween):
		damage_tween.kill()
	animated_sprite.stop()
	animated_sprite.modulate = Color(0.25, 0.25, 0.25, 1.0)
	respawn_timer.start()


func _on_respawn_timer_timeout() -> void:
	global_position = spawn_position
	health_component.reset_health()
	set_stamina(max_stamina)
	dodge_time_remaining = 0.0
	dodge_cooldown_remaining = 0.0
	is_dead = false
	is_dodging = false
	is_attacking = false
	velocity = Vector2.ZERO
	animated_sprite.modulate = default_modulate
	play_movement_animation(Vector2.ZERO, false)
