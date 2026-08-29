extends StaticBody2D


@export_node_path("CharacterBody2D") var player_path: NodePath
@export_node_path("CanvasLayer") var hud_path: NodePath
@export_range(0.1, 1.0, 0.05) var interaction_cooldown: float = 0.25
@export_multiline var first_page: String = "Village de l’Aube : route du nord."
@export_multiline var second_page: String = (
	"Attention aux créatures près des ruines."
)

@onready var player: CharacterBody2D = get_node_or_null(player_path) as CharacterBody2D
@onready var hud: CanvasLayer = get_node_or_null(hud_path) as CanvasLayer
@onready var interaction_prompt: Label = $InteractionPrompt
@onready var interaction_cooldown_timer: Timer = $InteractionCooldownTimer

var player_in_range: bool = false
var is_being_read: bool = false


func _ready() -> void:
	if not is_instance_valid(player):
		push_error("ReadableSign: le chemin du joueur est invalide.")
		return
	if (
		not is_instance_valid(hud)
		or not hud.has_method("show_dialogue")
		or not hud.has_signal("dialogue_finished")
	):
		push_error("ReadableSign: le PlayerHUD est invalide.")
		return

	hud.connect("dialogue_finished", _on_dialogue_finished)
	interaction_prompt.hide()


func _unhandled_input(event: InputEvent) -> void:
	if (
		not player_in_range
		or is_being_read
		or not interaction_cooldown_timer.is_stopped()
	):
		return
	if not event.is_action_pressed("interact"):
		return
	if event is InputEventKey and (event as InputEventKey).echo:
		return

	interaction_cooldown_timer.start(interaction_cooldown)
	is_being_read = true
	interaction_prompt.hide()
	hud.call("show_dialogue", "Panneau", [first_page, second_page])
	get_viewport().set_input_as_handled()


func _on_dialogue_finished() -> void:
	if not is_being_read:
		return

	is_being_read = false
	if player_in_range:
		interaction_prompt.show()


func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body != player:
		return

	player_in_range = true
	interaction_prompt.show()


func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body != player:
		return

	player_in_range = false
	interaction_prompt.hide()
