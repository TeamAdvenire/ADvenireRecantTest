extends Greatsword
class_name OldShovel

func _init() -> void:
	title = "Old Shovel"
	description = "" #TBD
	self.origin = "Commonly found in camps or from bodies. Ocassionally drops from certain enemies"
	self.icon = load("res://assets/items/Weapon/OldShovel.png")
	self.mainColor = Color.WHITE
	self.subColor =  Color.WHITE
	self.damageAmmount = 9
