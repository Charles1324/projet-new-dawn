class_name Inventory
extends Node


signal inventory_changed
signal item_added(item_data: ItemData, amount: int)


@export_range(1, 100, 1) var slot_count: int = 12

var items: Array[ItemData] = []
var quantities: Array[int] = []


func _ready() -> void:
	initialize_slots()


func add_item(item_data: ItemData, amount: int = 1) -> int:
	if item_data == null or amount <= 0:
		return amount

	initialize_slots()
	var remaining := amount

	for slot_index in slot_count:
		if not is_same_item(items[slot_index], item_data):
			continue

		var available_space := item_data.max_stack_size - quantities[slot_index]
		if available_space <= 0:
			continue

		var amount_to_add := mini(remaining, available_space)
		quantities[slot_index] += amount_to_add
		remaining -= amount_to_add
		if remaining == 0:
			return complete_item_addition(item_data, amount, remaining)

	for slot_index in slot_count:
		if items[slot_index] != null:
			continue

		var amount_to_add := mini(remaining, item_data.max_stack_size)
		items[slot_index] = item_data
		quantities[slot_index] = amount_to_add
		remaining -= amount_to_add
		if remaining == 0:
			return complete_item_addition(item_data, amount, remaining)

	return complete_item_addition(item_data, amount, remaining)


func complete_item_addition(
	item_data: ItemData,
	requested_amount: int,
	remaining_amount: int
) -> int:
	var added_amount := requested_amount - remaining_amount
	if added_amount > 0:
		inventory_changed.emit()
		item_added.emit(item_data, added_amount)
	return remaining_amount


func remove_item(slot_index: int, amount: int = 1) -> bool:
	if not is_valid_slot(slot_index) or amount <= 0:
		return false
	if items[slot_index] == null or quantities[slot_index] < amount:
		return false
	quantities[slot_index] -= amount
	if quantities[slot_index] == 0:
		items[slot_index] = null
	inventory_changed.emit()
	return true


func get_item(slot_index: int) -> ItemData:
	if not is_valid_slot(slot_index):
		return null
	return items[slot_index]


func get_quantity(slot_index: int) -> int:
	if not is_valid_slot(slot_index):
		return 0
	return quantities[slot_index]


func initialize_slots() -> void:
	if items.size() == slot_count and quantities.size() == slot_count:
		return

	items.resize(slot_count)
	quantities.resize(slot_count)


func is_valid_slot(slot_index: int) -> bool:
	return slot_index >= 0 and slot_index < slot_count


func is_same_item(first_item: ItemData, second_item: ItemData) -> bool:
	return (
		first_item != null
		and second_item != null
		and first_item.item_id == second_item.item_id
	)
