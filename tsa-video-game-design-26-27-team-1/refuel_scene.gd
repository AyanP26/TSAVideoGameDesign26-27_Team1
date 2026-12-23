extends Node2D

@onready var total_money_remaining = $TotalMoneyRemaining

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_money()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_money():
	total_money_remaining.text = "You have " + str(Global.money) + " currencies left"

func _on_buy_food_pressed() -> void:
	print("Food button clicked")
	get_tree().change_scene_to_file("res://buy_food_scene.tscn")


func _on_buy_fuel_pressed() -> void:
	print("Fuel button clicked")
	get_tree().change_scene_to_file("res://buy_fuel.tscn")


func _on_buy_water_pressed() -> void:
	print("Water button clicked")
	get_tree().change_scene_to_file("res://buy_water.tscn")


func _on_buy_ship_thrusters_pressed() -> void:
	print("Thrusters button clicked")
	get_tree().change_scene_to_file("res://buy_thrusters.tscn")


func _on_buy_ship_wings_pressed() -> void:
	print("Wings button clicked")
	get_tree().change_scene_to_file("res://buy_wings.tscn")
