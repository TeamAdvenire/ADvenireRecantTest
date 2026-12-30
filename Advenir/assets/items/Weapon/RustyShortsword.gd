extends Broadsword
class_name RustyShortsword

func _init() -> void:
	title = "Rusty Shortsword"
	description = "Its rusty, its musty, and most importantly it can kill things." #TBD
	self.origin = ""
	self.icon = load("res://assets/items/Weapon/Rusty Short Sword.png")
	self.mainColor = Color.WHITE
	self.subColor =  Color.WHITE
	self.damageAmmount = 5
