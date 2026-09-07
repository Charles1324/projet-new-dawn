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
@onready var item_name_label: Label = $InventoryPanel/MarginContainer/VBoxContainer/ItemDetails/NameLabel
@onready var item_description_label: Label = $InventoryPanel/MarginContainer/VBoxContainer/ItemDetails/DescriptionLabel
@onready var item_effect_label: Label = $InventoryPanel/MarginContainer/VBoxContainer/ItemDetails/EffectLabel
@onready var inventory_action_label: Label = $InventoryPanel/MarginContainer/VBoxContainer/ActionLabel
@onready var inventory_feedback_label: Label = $InventoryPanel/MarginContainer/VBoxContainer/FeedbackLabel
@onready var inventory_close_label: Label = $InventoryPanel/MarginContainer/VBoxContainer/CloseLabel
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
var drop_slot: int = -1
var drop_amount: int = 1
var drop_item: ItemData

@onready var drop_panel: PanelContainer = $DropPanel
@onready var drop_title: Label = $DropPanel/Margin/VBox/Title
@onready var drop_quantity: Label = $DropPanel/Margin/VBox/Quantity
@onready var drop_hint: Label = $DropPanel/Margin/VBox/Hint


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
	inventory_item_list.item_selected.connect(_on_inventory_item_selected)
	$DropPanel/Margin/VBox/Adjust/Less.pressed.connect(change_drop_amount.bind(-1))
	$DropPanel/Margin/VBox/Adjust/More.pressed.connect(change_drop_amount.bind(1))
	$DropPanel/Margin/VBox/Actions/Confirm.pressed.connect(confirm_drop)
	$DropPanel/Margin/VBox/Actions/Cancel.pressed.connect(cancel_drop)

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
	if drop_slot >= 0:
		if event.is_action_pressed("inventory_quantity_cancel"):
			cancel_drop()
		elif event.is_action_pressed("inventory_quantity_confirm"):
			confirm_drop()
		elif event.is_action_pressed("inventory_quantity_less"):
			change_drop_amount(-1)
		elif event.is_action_pressed("inventory_quantity_more"):
			change_drop_amount(1)
		get_viewport().set_input_as_handled()
		return

	if is_dialogue_active:
		if event.is_action_pressed("interact"):
			get_viewport().set_input_as_handled()
			advance_dialogue()
		return

	if event.is_action_pressed("inventory"):
		get_viewport().set_input_as_handled()
		toggle_inventory()
		return
	if is_inventory_open and event.is_action_pressed("inventory_use"):
		get_viewport().set_input_as_handled()
		use_selected_inventory_item()
		return
	if is_inventory_open and event.is_action_pressed("inventory_drop"):
		get_viewport().set_input_as_handled()
		drop_selected_inventory_item()


func _process(delta: float) -> void:
	if is_inventory_open and drop_slot < 0:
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
	inventory_feedback_label.text = ""
	inventory_action_label.text = "%s : Utiliser\n%s : Déposer…" % [
		get_action_hint(&"inventory_use"),
		get_action_hint(&"inventory_drop"),
	]
	inventory_close_label.text = "%s : Fermer" % get_action_hint(&"inventory")
	is_inventory_open = true
	inventory_panel.show()
	if (
		inventory_item_list.item_count > 0
		and inventory_item_list.is_item_selectable(0)
	):
		inventory_item_list.select(0)
	refresh_selected_item_details()
	inventory_navigation_direction = 0
	inventory_navigation_timer = 0.0
	get_tree().paused = true


func close_inventory() -> void:
	cancel_drop()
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
	refresh_selected_item_details()
	inventory_feedback_label.text = ""


func _on_inventory_item_selected(_index: int) -> void:
	refresh_selected_item_details()
	inventory_feedback_label.text = ""


func refresh_selected_item_details() -> void:
	item_name_label.text = "Aucun objet sélectionné"
	item_description_label.text = ""
	item_effect_label.text = ""
	var selection := inventory_item_list.get_selected_items()
	if selection.is_empty():
		return
	var slot_index: int = inventory_item_list.get_item_metadata(selection[0])
	var item := inventory.get_item(slot_index)
	if item == null:
		return
	item_name_label.text = item.display_name
	item_description_label.text = item.description
	if item.healing_amount > 0:
		item_effect_label.text = "Restaure jusqu’à %d PV." % item.healing_amount


func get_action_hint(action: StringName) -> String:
	var labels: PackedStringArray = []
	for event in InputMap.action_get_events(action):
		var label := event.as_text()
		if event is InputEventJoypadButton:
			# Noms Xbox pour les boutons de façade, comme dans le reste du prototype.
			var xbox_labels := {0: "A", 1: "B", 2: "X", 3: "Y"}
			label = xbox_labels.get(event.button_index, label)
		if not labels.has(label):
			labels.append(label)
	return " / ".join(labels) if not labels.is_empty() else "Non assigné"


func drop_selected_inventory_item() -> void:
	var selection := inventory_item_list.get_selected_items()
	if selection.is_empty():
		inventory_feedback_label.text = "Sélectionne un objet."
		return
	var slot_index: int = inventory_item_list.get_item_metadata(selection[0])
	if player.is_dead:
		inventory_feedback_label.text = "Impossible de déposer un objet après la mort."
		return
	drop_item = inventory.get_item(slot_index)
	if drop_item == null:
		return
	drop_slot = slot_index
	drop_amount = 1
	drop_title.text = "Déposer : %s" % drop_item.display_name
	drop_hint.text = "%s : −\n%s : +\n%s : Confirmer\n%s : Annuler" % [
		get_action_hint(&"inventory_quantity_less"),
		get_action_hint(&"inventory_quantity_more"),
		get_action_hint(&"inventory_quantity_confirm"),
		get_action_hint(&"inventory_quantity_cancel"),
	]
	change_drop_amount(0)
	inventory_panel.hide()
	drop_panel.show()


func change_drop_amount(change: int) -> void:
	if drop_slot < 0:
		return
	var available := inventory.get_quantity(drop_slot)
	if inventory.get_item(drop_slot) != drop_item or available < 1:
		cancel_drop()
		return
	drop_amount = clampi(drop_amount + change, 1, available)
	drop_quantity.text = "Quantité : %d / %d" % [drop_amount, available]


func cancel_drop() -> void:
	drop_slot = -1
	drop_item = null
	drop_panel.hide()
	if is_inventory_open:
		inventory_panel.show()
	inventory_navigation_direction = 0
	inventory_navigation_timer = 0.0


func confirm_drop() -> void:
	if drop_slot < 0:
		return
	var slot := drop_slot
	var amount := drop_amount
	var expected_item := drop_item
	cancel_drop()
	if inventory.get_item(slot) != expected_item:
		inventory_feedback_label.text = "Cet objet n’est plus disponible."
		return
	inventory_feedback_label.text = player.drop_inventory_item(slot, amount)


func use_selected_inventory_item() -> void:
	var selection := inventory_item_list.get_selected_items()
	if selection.is_empty():
		inventory_feedback_label.text = "Sélectionne un objet."
		return
	var slot_index: int = inventory_item_list.get_item_metadata(selection[0])
	inventory_feedback_label.text = player.use_inventory_item(slot_index)


func refresh_inventory_display() -> void:
	if not is_instance_valid(inventory):
		return

	var selection := inventory_item_list.get_selected_items()
	var previous_row := int(selection[0]) if not selection.is_empty() else 0
	var previous_slot := -1
	if not selection.is_empty():
		previous_slot = inventory_item_list.get_item_metadata(previous_row)
	inventory_item_list.clear()
	var used_slot_count := 0
	var selected_row := -1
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
		var row := inventory_item_list.item_count - 1
		# La ligne visible peut différer de l’emplacement réel après consommation.
		inventory_item_list.set_item_metadata(row, slot_index)
		if slot_index == previous_slot:
			selected_row = row

	if used_slot_count == 0:
		inventory_item_list.add_item("Inventaire vide", null, false)
	else:
		if selected_row < 0:
			selected_row = mini(previous_row, used_slot_count - 1)
		inventory_item_list.select(selected_row)
		inventory_item_list.ensure_current_is_visible()
	inventory_slots_label.text = "Emplacements : %d / %d" % [
		used_slot_count,
		inventory.slot_count,
	]
	refresh_selected_item_details()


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
