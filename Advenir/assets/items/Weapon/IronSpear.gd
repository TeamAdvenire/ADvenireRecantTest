extends Spear
class_name IronSpear

func _init() -> void:
	title = "Iron Spear"
	description = "" #TBD
	self.origin = "Crafted"
	self.icon = load("res://assets/items/Weapon/IronSpear.png")
	self.mainColor = Color("d7e8e7")
	self.subColor =  Color("bdcfce")
	self.spearColor =  Color("444444")
	self.damageAmmount = 5
