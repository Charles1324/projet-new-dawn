extends StaticBody2D


signal interacted


@export_node_path("CharacterBody2D") var player_path: NodePath
@export_range(0.1, 1.0, 0.05) var interaction_cooldown: float = 0.25

@onready var player: CharacterBody2D = get_node_or_null(player_path) as CharacterBody2D
@onready var quest_marker: Label = $QuestMarker
@onready var interaction_prompt: Label = $InteractionPrompt
@onready var interaction_cooldown_timer: Timer = $InteractionCooldownTimer

var player_in_range: bool = false


func _ready() -> void:
	if not is_instance_valid(player):
		push_error("QuestGiver: le chemin du joueur est invalide.")
	interaction_prompt.hide()


func _unhandled_input(event: InputEvent) -> void:
	if not player_in_range or not interaction_cooldown_timer.is_stopped():
		return
	if not event.is_action_pressed("interact"):
		return
	if event is InputEventKey and (event as InputEventKey).echo:
		return

	interaction_cooldown_timer.start(interaction_cooldown)
	interaction_prompt.hide()
	interacted.emit()
	get_viewport().set_input_as_handled()


func set_quest_marker(marker_text: String) -> void:
	quest_marker.text = marker_text
	quest_marker.visible = not marker_text.is_empty()


func enable_interaction() -> void:
	interaction_prompt.text = "E / X : Interagir"
	if player_in_range:
		interaction_prompt.show()


func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body != player:
		return

	player_in_range = true
	interaction_prompt.text = "E / X : Interagir"
	interaction_prompt.show()


func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body != player:
		return

	player_in_range = false
	interaction_prompt.hide()
	interaction_prompt.text = "E / X : Interagir"
