extends CharacterBody2D


@onready var health_component: HealthComponent = $HealthComponent
@onready var color_rect: ColorRect = $ColorRect

var default_color: Color


func _ready() -> void:
	default_color = color_rect.color


func take_damage(damage: int) -> void:
	health_component.take_damage(damage)


func _on_health_component_damaged(_damage: int) -> void:
	flash_on_hit()


func _on_health_component_died() -> void:
	queue_free()


func flash_on_hit() -> void:
	color_rect.color = Color.WHITE

	var tween := create_tween()
	tween.tween_property(color_rect, "color", default_color, 0.1)
