extends Greatsword
class_name SkyBreak

func _init() -> void:
	title = "Sky Break"
	description = "A blade capable of parting the skies above."
	self.origin = "Found in wind dungeon"
	self.icon = load("res://assets/items/Weapon/SkyBreak1.png")
	self.mainColor = Color.WHITE
	self.subColor =  Color.WHITE
	self.damageAmmount = 54
