extends Node


enum ObjectiveState {
	ACTIVE,
	COMPLETED,
}

@export_node_path("Node") var chaser_path: NodePath
@export_node_path("Node") var hud_path: NodePath

var objective_state: ObjectiveState = ObjectiveState.ACTIVE
var chaser: Node
var hud: Node


func _ready() -> void:
	chaser = get_node_or_null(chaser_path)
	hud = get_node_or_null(hud_path)

	if not is_instance_valid(chaser) or not chaser.has_signal("defeated"):
		push_error("DemoObjective: le Chaser ou son signal defeated est introuvable.")
		return
	if not is_instance_valid(hud) or not hud.has_method("show_objective"):
		push_error("DemoObjective: le PlayerHUD est invalide.")
		return

	chaser.connect("defeated", _on_chaser_defeated)
	hud.call("show_objective", "Objectif : vaincre le Chaser")


func _on_chaser_defeated() -> void:
	if objective_state == ObjectiveState.COMPLETED:
		return

	objective_state = ObjectiveState.COMPLETED
	hud.call("show_objective_completed", "Objectif accompli !")
