extends Node


enum ObjectiveState {
	NOT_STARTED,
	ACTIVE,
	READY_TO_TURN_IN,
	COMPLETED,
}

@export_node_path("Node") var chaser_path: NodePath
@export_node_path("Node") var hud_path: NodePath
@export_node_path("Node") var quest_giver_path: NodePath

var objective_state: ObjectiveState = ObjectiveState.NOT_STARTED
var chaser: Node
var hud: Node
var quest_giver: Node
var chaser_was_defeated: bool = false


func _ready() -> void:
	chaser = get_node_or_null(chaser_path)
	hud = get_node_or_null(hud_path)
	quest_giver = get_node_or_null(quest_giver_path)

	if not is_instance_valid(chaser) or not chaser.has_signal("defeated"):
		push_error("DemoObjective: le Chaser ou son signal defeated est introuvable.")
		return
	if not is_instance_valid(hud) or not hud.has_method("show_objective"):
		push_error("DemoObjective: le PlayerHUD est invalide.")
		return
	if (
		not is_instance_valid(quest_giver)
		or not quest_giver.has_signal("interacted")
		or not quest_giver.has_method("show_message")
		or not quest_giver.has_method("repeat_last_message")
		or not quest_giver.has_method("set_quest_marker")
		or not quest_giver.has_method("enable_interaction")
	):
		push_error("DemoObjective: le PNJ ou son interface est invalide.")
		return

	chaser.connect("defeated", _on_chaser_defeated)
	quest_giver.connect("interacted", _on_quest_giver_interacted)
	quest_giver.call("set_quest_marker", "!")
	hud.call("show_objective", "Objectif : parler au villageois")


func _on_quest_giver_interacted() -> void:
	match objective_state:
		ObjectiveState.NOT_STARTED:
			if chaser_was_defeated:
				quest_giver.call(
					"show_message",
					"Tu as déjà vaincu le slime ?\nMerci pour ton aide !"
				)
				complete_objective()
			else:
				objective_state = ObjectiveState.ACTIVE
				quest_giver.call("set_quest_marker", "")
				quest_giver.call(
					"show_message",
					"Un slime rôde près d’ici.\nPeux-tu t’en débarrasser ?"
				)
				hud.call("show_objective", "Objectif : vaincre le Chaser")
		ObjectiveState.ACTIVE:
			quest_giver.call("repeat_last_message")
		ObjectiveState.READY_TO_TURN_IN:
			quest_giver.call(
				"show_message",
				"Merci ! La route devrait être\nplus sûre maintenant."
			)
			complete_objective()
		ObjectiveState.COMPLETED:
			quest_giver.call("repeat_last_message")


func _on_chaser_defeated() -> void:
	chaser_was_defeated = true
	if objective_state != ObjectiveState.ACTIVE:
		return

	objective_state = ObjectiveState.READY_TO_TURN_IN
	quest_giver.call("set_quest_marker", "?")
	quest_giver.call("enable_interaction")
	hud.call("show_objective", "Objectif : retourner voir le villageois")


func complete_objective() -> void:
	objective_state = ObjectiveState.COMPLETED
	quest_giver.call("set_quest_marker", "")
	hud.call("show_objective_completed", "Quête accomplie !")
