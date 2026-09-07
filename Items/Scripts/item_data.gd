class_name ItemData
extends Resource


@export var item_id: StringName
@export var display_name: String
@export_multiline var description: String
@export var icon: Texture2D
@export_range(1, 999, 1) var max_stack_size: int = 1
@export_range(0, 999, 1) var healing_amount: int = 0
