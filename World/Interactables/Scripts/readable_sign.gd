extends StaticBody2D


@export_node_path("CanvasLayer") var hud_path: NodePath
@export_multiline var first_page: String = "Village de l’Aube : route du nord."
@export_multiline var second_page: String = (
	"Attention aux créatures près des ruines."
)

@onready var hud: CanvasLayer = get_node_or_null(hud_path) as CanvasLayer
@onready var interaction_prompt: Label = $InteractionPrompt

var interaction_controller: InteractionController
var is_being_read: bool = false


func _ready() -> void:
	if (
		not is_instance_valid(hud)
		or not hud.has_method("show_dialogue")
		or not hud.has_signal("dialogue_finished")
	):
		push_error("ReadableSign: le PlayerHUD est invalide.")
		return

	hud.connect("dialogue_finished", _on_dialogue_finished)
	interaction_prompt.hide()


func interact() -> void:
	if is_being_read:
		return

	is_being_read = true
	interaction_prompt.hide()
	hud.call("show_dialogue", "Panneau", [first_page, second_page])


func set_interaction_selected(is_selected: bool) -> void:
	interaction_prompt.visible = is_selected and not is_being_read


func _on_dialogue_finished() -> void:
	if not is_being_read:
		return

	is_being_read = false
	if (
		is_instance_valid(interaction_controller)
		and interaction_controller.is_interactable_selected(self)
	):
		interaction_prompt.show()


func _on_interaction_area_body_entered(body: Node2D) -> void:
	var controller := body.get_node_or_null("InteractionController") as InteractionController
	if not is_instance_valid(controller):
		return

	interaction_controller = controller
	interaction_controller.register_interactable(self)


func _on_interaction_area_body_exited(body: Node2D) -> void:
	var controller := body.get_node_or_null("InteractionController") as InteractionController
	if not is_instance_valid(controller) or controller != interaction_controller:
		return

	interaction_controller.unregister_interactable(self)
	interaction_controller = null
	interaction_prompt.hide()
