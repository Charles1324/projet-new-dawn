extends Node


enum ObjectiveState {
	NOT_STARTED,
	ACTIVE,
	READY_TO_TURN_IN,
	COMPLETED,
}

enum DialoguePurpose {
	NONE,
	ACCEPT_QUEST,
	TURN_IN_QUEST,
	COMPLETE_ALREADY_DEFEATED,
}

const QUEST_OFFER_DIALOGUE := [
	"Bonjour, aventurier.",
	"Un slime rôde près d’ici. Peux-tu t’en débarrasser ?",
]
const QUEST_COMPLETE_DIALOGUE := [
	"Merci !",
	"La route devrait être plus sûre maintenant.",
	"Laisse-moi soigner tes blessures avant ton départ.",
]
const ALREADY_DEFEATED_DIALOGUE := [
	"Tu as déjà vaincu le slime ?",
	"Merci pour ton aide !",
]

@export_node_path("Node") var chaser_path: NodePath
@export_node_path("Node") var hud_path: NodePath
@export_node_path("Node") var player_path: NodePath
@export_node_path("Node") var quest_giver_path: NodePath

var objective_state: ObjectiveState = ObjectiveState.NOT_STARTED
var chaser: Node
var hud: Node
var player: Node
var quest_giver: Node
var chaser_was_defeated: bool = false
var pending_dialogue_purpose: DialoguePurpose = DialoguePurpose.NONE
var last_dialogue_pages: Array = []


func _ready() -> void:
	chaser = get_node_or_null(chaser_path)
	hud = get_node_or_null(hud_path)
	player = get_node_or_null(player_path)
	quest_giver = get_node_or_null(quest_giver_path)

	if not is_instance_valid(chaser) or not chaser.has_signal("defeated"):
		push_error("DemoObjective: le Chaser ou son signal defeated est introuvable.")
		return
	if (
		not is_instance_valid(hud)
		or not hud.has_method("show_objective")
		or not hud.has_method("show_dialogue")
		or not hud.has_signal("dialogue_finished")
	):
		push_error("DemoObjective: le PlayerHUD est invalide.")
		return
	if not is_instance_valid(player) or not player.has_method("restore_resources"):
		push_error("DemoObjective: le joueur ou sa restauration est invalide.")
		return
	if (
		not is_instance_valid(quest_giver)
		or not quest_giver.has_signal("interacted")
		or not quest_giver.has_method("set_quest_marker")
		or not quest_giver.has_method("enable_interaction")
	):
		push_error("DemoObjective: le PNJ ou son interface est invalide.")
		return

	chaser.connect("defeated", _on_chaser_defeated)
	quest_giver.connect("interacted", _on_quest_giver_interacted)
	hud.connect("dialogue_finished", _on_dialogue_finished)
	quest_giver.call("set_quest_marker", "!")
	hud.call("show_objective", "Objectif : parler au villageois")


func _on_quest_giver_interacted() -> void:
	match objective_state:
		ObjectiveState.NOT_STARTED:
			if chaser_was_defeated:
				start_dialogue(
					ALREADY_DEFEATED_DIALOGUE,
					DialoguePurpose.COMPLETE_ALREADY_DEFEATED
				)
			else:
				start_dialogue(
					QUEST_OFFER_DIALOGUE,
					DialoguePurpose.ACCEPT_QUEST
				)
		ObjectiveState.ACTIVE:
			start_dialogue(last_dialogue_pages)
		ObjectiveState.READY_TO_TURN_IN:
			start_dialogue(
				QUEST_COMPLETE_DIALOGUE,
				DialoguePurpose.TURN_IN_QUEST
			)
		ObjectiveState.COMPLETED:
			start_dialogue(last_dialogue_pages)


func start_dialogue(
	pages: Array,
	purpose: DialoguePurpose = DialoguePurpose.NONE
) -> void:
	last_dialogue_pages = pages.duplicate()
	pending_dialogue_purpose = purpose
	hud.call("show_dialogue", "Villageois", last_dialogue_pages)


func _on_dialogue_finished() -> void:
	match pending_dialogue_purpose:
		DialoguePurpose.ACCEPT_QUEST:
			objective_state = ObjectiveState.ACTIVE
			quest_giver.call("set_quest_marker", "")
			hud.call("show_objective", "Objectif : vaincre le Chaser")
		DialoguePurpose.TURN_IN_QUEST:
			complete_objective()
		DialoguePurpose.COMPLETE_ALREADY_DEFEATED:
			complete_objective()

	pending_dialogue_purpose = DialoguePurpose.NONE
	quest_giver.call("enable_interaction")


func _on_chaser_defeated() -> void:
	chaser_was_defeated = true
	if objective_state != ObjectiveState.ACTIVE:
		return

	objective_state = ObjectiveState.READY_TO_TURN_IN
	quest_giver.call("set_quest_marker", "?")
	quest_giver.call("enable_interaction")
	hud.call("show_objective", "Objectif : retourner voir le villageois")


func complete_objective() -> void:
	if objective_state == ObjectiveState.COMPLETED:
		return

	objective_state = ObjectiveState.COMPLETED
	player.call("restore_resources")
	quest_giver.call("set_quest_marker", "")
	hud.call("show_objective_completed", "Quête accomplie !")
