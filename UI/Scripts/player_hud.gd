extends CanvasLayer


signal dialogue_finished


@export_node_path("Node") var player_path: NodePath
@export_range(1.0, 120.0, 1.0) var dialogue_characters_per_second: float = 45.0

@onready var health_bar: ProgressBar = $MarginContainer/VBoxContainer/HealthBar
@onready var stamina_bar: ProgressBar = $MarginContainer/VBoxContainer/StaminaBar
@onready var objective_label: Label = $ObjectivePanel/ObjectiveLabel
@onready var dialogue_panel: PanelContainer = $DialoguePanel
@onready var speaker_label: Label = $DialoguePanel/MarginContainer/VBoxContainer/SpeakerLabel
@onready var dialogue_label: Label = $DialoguePanel/MarginContainer/VBoxContainer/DialogueLabel
@onready var continue_label: Label = $DialoguePanel/MarginContainer/VBoxContainer/ContinueLabel

var player: Node
var health_component: HealthComponent
var dialogue_pages: Array = []
var dialogue_page_index: int = 0
var dialogue_character_progress: float = 0.0
var dialogue_page_character_count: int = 0
var is_dialogue_active: bool = false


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
	dialogue_panel.hide()


func _unhandled_input(event: InputEvent) -> void:
	if not is_dialogue_active or not event.is_action_pressed("interact"):
		return
	if event is InputEventKey and (event as InputEventKey).echo:
		return

	get_viewport().set_input_as_handled()
	advance_dialogue()


func _process(delta: float) -> void:
	if not is_dialogue_active or is_dialogue_page_fully_visible():
		return

	dialogue_character_progress += dialogue_characters_per_second * delta
	dialogue_label.visible_characters = min(
		int(dialogue_character_progress),
		dialogue_page_character_count
	)
	if is_dialogue_page_fully_visible():
		update_continue_label()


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


func show_dialogue(speaker_name: String, pages: Array) -> void:
	if pages.is_empty():
		return

	dialogue_pages = pages.duplicate()
	dialogue_page_index = 0
	is_dialogue_active = true
	speaker_label.text = speaker_name
	dialogue_panel.show()
	update_dialogue_page()
	get_tree().paused = true


func advance_dialogue() -> void:
	if not is_dialogue_page_fully_visible():
		dialogue_character_progress = float(dialogue_page_character_count)
		dialogue_label.visible_characters = dialogue_page_character_count
		update_continue_label()
		return

	dialogue_page_index += 1
	if dialogue_page_index >= dialogue_pages.size():
		close_dialogue()
		return

	update_dialogue_page()


func update_dialogue_page() -> void:
	dialogue_label.text = str(dialogue_pages[dialogue_page_index])
	dialogue_page_character_count = dialogue_label.text.length()
	dialogue_character_progress = 0.0
	dialogue_label.visible_characters = 0
	update_continue_label()


func update_continue_label() -> void:
	if not is_dialogue_page_fully_visible():
		continue_label.text = "E / X : Afficher"
		return

	continue_label.text = (
		"E / X : Fermer"
		if dialogue_page_index == dialogue_pages.size() - 1
		else "E / X : Continuer"
	)


func is_dialogue_page_fully_visible() -> bool:
	return dialogue_label.visible_characters >= dialogue_page_character_count


func close_dialogue() -> void:
	dialogue_panel.hide()
	dialogue_pages.clear()
	dialogue_page_index = 0
	dialogue_character_progress = 0.0
	dialogue_page_character_count = 0
	dialogue_label.visible_characters = -1
	is_dialogue_active = false
	get_tree().paused = false
	dialogue_finished.emit()
