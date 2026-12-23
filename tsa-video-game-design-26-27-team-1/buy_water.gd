extends Node2D

@onready var quantity_buy_water_input = $QuantityBuyWaterInput
@onready var quantity_sell_water_input = $QuantitySellWaterInput
@onready var buy_total_price = $BuyTotalPrice
@onready var sell_total_price = $SellTotalPrice
@onready var total_money_remaining = $TotalMoneyRemaining

var buy_water_price_per_liter = 5
var sell_water_price_per_liter = 5


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_money()
	update_buy_total()
	update_sell_total()
	
	quantity_buy_water_input.text_changed.connect(_on_buy_water_input_text_changed)
	quantity_sell_water_input.text_changed.connect(_on_sell_water_input_text_changed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_button_pressed() -> void:
	print("Back button clicked")
	get_tree().change_scene_to_file("res://refuel_scene.tscn")

func get_quantity(input: LineEdit) -> int:
	var text = input.text.strip_edges()
	
	if not text.is_valid_int():
		return 0
	
	return max(0, int(text))

func update_money():
	total_money_remaining.text = "You have " + str(Global.money) + " currencies left"

func update_buy_total():
	var quantity = get_quantity(quantity_buy_water_input)
	var total = buy_water_price_per_liter*quantity
	
	buy_total_price.text = "Buy Total: " + str(total) + " currencies"

func update_sell_total():
	var quantity = get_quantity(quantity_sell_water_input)
	var total = sell_water_price_per_liter*quantity
	
	sell_total_price.text = "Sell Total: " + str(total) + " currencies"

func _on_buy_water_input_text_changed(new_text: String) -> void:
	update_buy_total()

func _on_sell_water_input_text_changed(new_text: String) -> void:
	update_sell_total()

func _on_buy_water_pressed() -> void:
	var quantity = get_quantity(quantity_buy_water_input)
	
	if quantity <= 0:
		print("Enter a valid buy quantity")
		return
	
	var total = buy_water_price_per_liter*quantity
	
	if Global.buy(total):
		print("Bought ", quantity, " liters!")
		update_money()
		quantity_buy_water_input.clear()
		update_buy_total()
	else:
		print("Not enough money")

func _on_sell_water_pressed() -> void:
	var quantity = get_quantity(quantity_sell_water_input)
	
	if quantity <= 0:
		print("Enter a valid sell quantity")
		return
	
	var total = sell_water_price_per_liter*quantity
	
	Global.sell(total)
	
	print("Sold ", quantity, " liters")
	update_money()
	quantity_sell_water_input.clear()
	update_sell_total()
