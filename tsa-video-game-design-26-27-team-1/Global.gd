extends Node

signal money_changed

var money = 100

#func _ready() -> void:
	#pass
	#
#func _process(delta: float) -> void:
	#pass

func buy(price):
	if money >= price:
		money -= price
		money_changed.emit()
		return true

	return false

func sell(price):
	money += price
	money_changed.emit()
