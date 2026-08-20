extends CanvasLayer


@export_node_path("Node") var player_path: NodePath

@onready var health_bar: ProgressBar = $MarginContainer/VBoxContainer/HealthBar
@onready var stamina_bar: ProgressBar = $MarginContainer/VBoxContainer/StaminaBar
@onready var objective_label: Label = $ObjectivePanel/ObjectiveLabel

var player: Node
var health_component: HealthComponent


func _ready() -> void:
	player = get_node_or_null(player_path)
	if not is_instance_valid(player):
		push_error("PlayerHUD: le chemin du joueur est invalide.")
		return

	health_component = player.get_node_or_null("HealthComponent") as HealthComponent
	if not is_instance_valid(health_component):
		push_error("PlayerHUD: le HealthComponent du joueur est introuvable.")
		return

	health_component.health_changed.connect(_on_health_changed)
	player.connect("stamina_changed", _on_stamina_changed)

	_on_health_changed(health_component.current_health, health_component.max_health)
	_on_stamina_changed(
		float(player.get("current_stamina")),
		float(player.get("max_stamina"))
	)


func _on_health_changed(current_health: int, max_health: int) -> void:
	health_bar.max_value = max_health
	health_bar.value = current_health


func _on_stamina_changed(current_stamina: float, max_stamina: float) -> void:
	stamina_bar.max_value = max_stamina
	stamina_bar.value = current_stamina


func show_objective(objective_text: String) -> void:
	objective_label.modulate = Color.WHITE
	objective_label.text = objective_text


func show_objective_completed(completion_text: String) -> void:
	objective_label.modulate = Color(0.4, 1.0, 0.4, 1.0)
	objective_label.text = completion_text
