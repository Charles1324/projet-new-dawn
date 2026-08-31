extends CanvasLayer


signal dialogue_finished


@export_node_path("Node") var player_path: NodePath
@export_range(1.0, 120.0, 1.0) var dialogue_characters_per_second: float = 45.0
@export_range(0.1, 1.0, 0.05) var inventory_navigation_initial_delay: float = 0.3
@export_range(0.05, 0.5, 0.05) var inventory_navigation_repeat_delay: float = 0.15
@export_range(1.0, 10.0, 0.5) var pickup_log_duration: float = 3.0
@export_range(1, 8, 1) var pickup_log_max_messages: int = 4

@onready var health_bar: ProgressBar = $MarginContainer/VBoxContainer/HealthBar
@onready var stamina_bar: ProgressBar = $MarginContainer/VBoxContainer/StaminaBar
@onready var objective_label: Label = $ObjectivePanel/ObjectiveLabel
@onready var pickup_log: VBoxContainer = $PickupLog
@onready var inventory_panel: PanelContainer = $InventoryPanel
@onready var inventory_slots_label: Label = (
	$InventoryPanel/MarginContainer/VBoxContainer/SlotsLabel
)
@onready var inventory_item_list: ItemList = (
	$InventoryPanel/MarginContainer/VBoxContainer/ItemList
)
@onready var dialogue_panel: PanelContainer = $DialoguePanel
@onready var speaker_label: Label = $DialoguePanel/MarginContainer/VBoxContainer/SpeakerLabel
@onready var dialogue_label: Label = $DialoguePanel/MarginContainer/VBoxContainer/DialogueLabel
@onready var continue_label: Label = $DialoguePanel/MarginContainer/VBoxContainer/ContinueLabel

var player: Node
var health_component: HealthComponent
var inventory: Inventory
var dialogue_pages: Array = []
var dialogue_page_index: int = 0
var dialogue_character_progress: float = 0.0
var dialogue_page_character_count: int = 0
var is_dialogue_active: bool = false
var is_inventory_open: bool = false
var inventory_navigation_direction: int = 0
var inventory_navigation_timer: float = 0.0


func _ready() -> void:
	player = get_node_or_null(player_path)
	if not is_instance_valid(player):
		push_error("PlayerHUD: le chemin du joueur est invalide.")
		return

	health_component = player.get_node_or_null("HealthComponent") as HealthComponent
	if not is_instance_valid(health_component):
		push_error("PlayerHUD: le HealthComponent du joueur est introuvable.")
		return
	inventory = player.get_node_or_null("Inventory") as Inventory
	if not is_instance_valid(inventory):
		push_error("PlayerHUD: l’Inventory du joueur est introuvable.")
		return

	health_component.health_changed.connect(_on_health_changed)
	player.connect("stamina_changed", _on_stamina_changed)
	inventory.inventory_changed.connect(_on_inventory_changed)
	inventory.item_added.connect(_on_item_added)

	_on_health_changed(health_component.current_health, health_component.max_health)
	_on_stamina_changed(
		float(player.get("current_stamina")),
		float(player.get("max_stamina"))
	)
	refresh_inventory_display()
	inventory_panel.hide()
	dialogue_panel.hide()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and (event as InputEventKey).echo:
		return

	if is_dialogue_active:
		if event.is_action_pressed("interact"):
			get_viewport().set_input_as_handled()
			advance_dialogue()
		return

	if event.is_action_pressed("inventory"):
		get_viewport().set_input_as_handled()
		toggle_inventory()


func _process(delta: float) -> void:
	if is_inventory_open:
		update_inventory_navigation(delta)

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


func _on_inventory_changed() -> void:
	refresh_inventory_display()


func _on_item_added(item_data: ItemData, amount: int) -> void:
	var message := Label.new()
	message.text = "+%d %s" % [amount, item_data.display_name]
	message.add_theme_color_override("font_color", Color.WHITE)
	message.add_theme_color_override("font_outline_color", Color(0.0, 0.0, 0.0, 0.9))
	message.add_theme_constant_override("outline_size", 4)
	pickup_log.add_child(message)

	while pickup_log.get_child_count() > pickup_log_max_messages:
		var oldest_message := pickup_log.get_child(0)
		pickup_log.remove_child(oldest_message)
		oldest_message.queue_free()

	await get_tree().create_timer(pickup_log_duration).timeout
	if not is_instance_valid(message):
		return

	var fade_tween := message.create_tween()
	fade_tween.tween_property(message, "modulate:a", 0.0, 0.35)
	await fade_tween.finished
	if is_instance_valid(message):
		message.queue_free()


func toggle_inventory() -> void:
	if is_inventory_open:
		close_inventory()
	else:
		open_inventory()


func open_inventory() -> void:
	refresh_inventory_display()
	is_inventory_open = true
	inventory_panel.show()
	if (
		inventory_item_list.item_count > 0
		and inventory_item_list.is_item_selectable(0)
	):
		inventory_item_list.select(0)
	inventory_navigation_direction = 0
	inventory_navigation_timer = 0.0
	get_tree().paused = true


func close_inventory() -> void:
	inventory_panel.hide()
	is_inventory_open = false
	inventory_navigation_direction = 0
	inventory_navigation_timer = 0.0
	get_tree().paused = false


func update_inventory_navigation(delta: float) -> void:
	var direction := 0
	if Input.is_action_pressed("inventory_down"):
		direction = 1
	elif Input.is_action_pressed("inventory_up"):
		direction = -1

	if direction == 0:
		inventory_navigation_direction = 0
		inventory_navigation_timer = 0.0
		return

	if direction != inventory_navigation_direction:
		inventory_navigation_direction = direction
		inventory_navigation_timer = inventory_navigation_initial_delay
		move_inventory_selection(direction)
		return

	inventory_navigation_timer -= delta
	if inventory_navigation_timer > 0.0:
		return

	inventory_navigation_timer = inventory_navigation_repeat_delay
	move_inventory_selection(direction)


func move_inventory_selection(direction: int) -> void:
	if inventory_item_list.item_count == 0:
		return

	var selected_items := inventory_item_list.get_selected_items()
	if selected_items.is_empty():
		return

	var next_index: int = clampi(
		selected_items[0] + direction,
		0,
		inventory_item_list.item_count - 1
	)
	inventory_item_list.select(next_index)
	inventory_item_list.ensure_current_is_visible()


func refresh_inventory_display() -> void:
	if not is_instance_valid(inventory):
		return

	inventory_item_list.clear()
	var used_slot_count := 0
	for slot_index in inventory.slot_count:
		var item_data := inventory.get_item(slot_index)
		if item_data == null:
			continue

		used_slot_count += 1
		inventory_item_list.add_item(
			"%s × %d" % [
				item_data.display_name,
				inventory.get_quantity(slot_index),
			],
			item_data.icon,
			true
		)

	if used_slot_count == 0:
		inventory_item_list.add_item("Inventaire vide", null, false)
	inventory_slots_label.text = "Emplacements : %d / %d" % [
		used_slot_count,
		inventory.slot_count,
	]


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
