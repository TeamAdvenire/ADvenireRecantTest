extends Greatsword
class_name RoyalGreatsword

func _init() -> void:
	title = "Royal Greatsword"
	description = "A greatsword used by Leisterian Knights"
	self.origin = "Dropped by certain enemies. Found in major cities"
	self.icon = load("res://assets/items/Weapon/RoyalGreatsword.png")
	self.mainColor = Color("b8c8cb")
	self.subColor =  Color("791b7d")
	self.damageAmmount = 17
