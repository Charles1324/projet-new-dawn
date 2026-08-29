class_name InteractionController
extends Node


@export_range(0.1, 1.0, 0.05) var interaction_cooldown: float = 0.25

var nearby_interactables: Array[Node2D] = []
var selected_interactable: Node2D
var cooldown_remaining: float = 0.0


func _process(delta: float) -> void:
	cooldown_remaining = maxf(cooldown_remaining - delta, 0.0)
	remove_invalid_interactables()
	refresh_selection()


func _unhandled_input(event: InputEvent) -> void:
	if not is_instance_valid(selected_interactable) or cooldown_remaining > 0.0:
		return
	if not event.is_action_pressed("interact"):
		return
	if event is InputEventKey and (event as InputEventKey).echo:
		return

	cooldown_remaining = interaction_cooldown
	selected_interactable.call("interact")
	get_viewport().set_input_as_handled()


func register_interactable(interactable: Node2D) -> void:
	if (
		not is_instance_valid(interactable)
		or not interactable.has_method("interact")
		or not interactable.has_method("set_interaction_selected")
		or interactable in nearby_interactables
	):
		return

	nearby_interactables.append(interactable)
	refresh_selection()


func unregister_interactable(interactable: Node2D) -> void:
	nearby_interactables.erase(interactable)
	if selected_interactable == interactable:
		selected_interactable.call("set_interaction_selected", false)
		selected_interactable = null
	refresh_selection()


func is_interactable_selected(interactable: Node2D) -> bool:
	return selected_interactable == interactable


func refresh_selection() -> void:
	var closest_interactable: Node2D
	var closest_distance_squared := INF
	var player := get_parent() as Node2D
	if not is_instance_valid(player):
		return

	for interactable in nearby_interactables:
		var distance_squared := player.global_position.distance_squared_to(
			interactable.global_position
		)
		if distance_squared < closest_distance_squared:
			closest_distance_squared = distance_squared
			closest_interactable = interactable

	if selected_interactable == closest_interactable:
		return
	if is_instance_valid(selected_interactable):
		selected_interactable.call("set_interaction_selected", false)

	selected_interactable = closest_interactable
	if is_instance_valid(selected_interactable):
		selected_interactable.call("set_interaction_selected", true)


func remove_invalid_interactables() -> void:
	for index in range(nearby_interactables.size() - 1, -1, -1):
		if not is_instance_valid(nearby_interactables[index]):
			nearby_interactables.remove_at(index)
