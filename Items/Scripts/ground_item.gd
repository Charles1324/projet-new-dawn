class_name GroundItem
extends Area2D


@export var item_data: ItemData
@export_range(1, 999, 1) var quantity: int = 1
@export_range(0.5, 5.0, 0.1) var highlight_flash_speed: float = 2.0
@export_range(0.1, 1.0, 0.05) var highlight_flash_intensity: float = 0.65

@onready var sprite: Sprite2D = $Sprite2D
@onready var interaction_prompt: Label = $InteractionPrompt
@onready var highlight_material: ShaderMaterial = sprite.material as ShaderMaterial

var interaction_controller: InteractionController


func _ready() -> void:
	interaction_prompt.hide()
	highlight_material.set_shader_parameter("highlight_enabled", false)
	highlight_material.set_shader_parameter("flash_speed", highlight_flash_speed)
	highlight_material.set_shader_parameter("flash_intensity", highlight_flash_intensity)
	if item_data == null:
		push_error("GroundItem: aucune ressource ItemData n’est assignée.")
		return

	sprite.texture = item_data.icon
	update_interaction_prompt()


func interact() -> void:
	if not is_instance_valid(interaction_controller) or item_data == null:
		return

	var inventory := interaction_controller.get_parent().get_node_or_null(
		"Inventory"
	) as Inventory
	if not is_instance_valid(inventory):
		push_error("GroundItem: le joueur ne possède pas d’Inventory.")
		return

	quantity = inventory.add_item(item_data, quantity)
	if quantity > 0:
		update_interaction_prompt()
		return

	interaction_controller.unregister_interactable(self)
	interaction_controller = null
	queue_free()


func set_interaction_selected(is_selected: bool) -> void:
	interaction_prompt.visible = is_selected
	highlight_material.set_shader_parameter("highlight_enabled", is_selected)


func update_interaction_prompt() -> void:
	interaction_prompt.text = "E / X : Ramasser %s" % item_data.display_name


func _on_body_entered(body: Node2D) -> void:
	var controller := body.get_node_or_null(
		"InteractionController"
	) as InteractionController
	if not is_instance_valid(controller):
		return

	interaction_controller = controller
	interaction_controller.register_interactable(self)


func _on_body_exited(body: Node2D) -> void:
	var controller := body.get_node_or_null(
		"InteractionController"
	) as InteractionController
	if not is_instance_valid(controller) or controller != interaction_controller:
		return

	interaction_controller.unregister_interactable(self)
	interaction_controller = null
	interaction_prompt.hide()
	highlight_material.set_shader_parameter("highlight_enabled", false)
