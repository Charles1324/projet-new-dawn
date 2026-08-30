extends StaticBody2D


signal interacted


@onready var quest_marker: Label = $QuestMarker
@onready var interaction_prompt: Label = $InteractionPrompt

var interaction_controller: InteractionController


func _ready() -> void:
	interaction_prompt.hide()


func interact() -> void:
	interaction_prompt.hide()
	interacted.emit()


func set_interaction_selected(is_selected: bool) -> void:
	interaction_prompt.visible = is_selected


func set_quest_marker(marker_text: String) -> void:
	quest_marker.text = marker_text
	quest_marker.visible = not marker_text.is_empty()


func enable_interaction() -> void:
	interaction_prompt.text = "E / X : Interagir"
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
	interaction_prompt.text = "E / X : Interagir"
	interaction_controller.register_interactable(self)


func _on_interaction_area_body_exited(body: Node2D) -> void:
	var controller := body.get_node_or_null("InteractionController") as InteractionController
	if not is_instance_valid(controller) or controller != interaction_controller:
		return

	interaction_controller.unregister_interactable(self)
	interaction_controller = null
	interaction_prompt.hide()
	interaction_prompt.text = "E / X : Interagir"
