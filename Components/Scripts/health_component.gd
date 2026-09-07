class_name HealthComponent
extends Node


signal damaged(damage: int)
signal died
signal health_changed(current_health: int, max_health: int)


@export var max_health: int = 3

var current_health: int


func _ready() -> void:
	current_health = max_health
	health_changed.emit(current_health, max_health)


func take_damage(damage: int) -> void:
	if damage <= 0 or current_health == 0:
		return

	var applied_damage := mini(damage, current_health)
	current_health -= applied_damage
	damaged.emit(applied_damage)
	health_changed.emit(current_health, max_health)

	if current_health == 0:
		died.emit()


func heal(amount: int) -> int:
	if amount <= 0 or current_health <= 0:
		return 0
	var restored := mini(amount, max_health - current_health)
	if restored <= 0:
		return 0
	current_health += restored
	health_changed.emit(current_health, max_health)
	return restored


func reset_health() -> void:
	current_health = max_health
	health_changed.emit(current_health, max_health)
