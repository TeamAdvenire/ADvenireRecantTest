extends Greatsword
class_name FallenOnesGreatsword

func _init() -> void:
	title = "Fallen One's Greatsword"
	description = "Legends tell of an ancient king who wielded this blade to assert his authority over his subjects."
	self.origin = "Found in underground dungeon (idk which)"
	self.icon = load("res://assets/items/Weapon/FallenOnesGreatsword.png")
	self.mainColor = Color.WHITE
	self.subColor =  Color.WHITE
	self.damageAmmount = 58
