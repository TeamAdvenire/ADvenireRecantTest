extends Spear
class_name TradeWinds

func _init() -> void:
	title = "Trade Winds"
	description = "A spear said to have been wielded by a legendary explorer on his travels throughout the world." 
	self.origin = "Crafted after completing \"Trade Empire\" Questline"
	self.icon = load("res://assets/items/Weapon/TradeWinds.png")
	self.mainColor = Color("b7b5b5")
	self.subColor =  Color("d97474")
	self.spearColor =  Color("684432")
	self.damageAmmount = 19
