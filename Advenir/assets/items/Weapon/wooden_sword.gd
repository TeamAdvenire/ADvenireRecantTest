extends Broadsword
class_name WoodenSword

const skyfallAbility := preload("res://assets/abilities/skyfall.tscn")

func _init() -> void:
	title = "Wooden Sword"
	description = "Is a cool sword"
	self.origin = ""
	self.icon = load("res://assets/items/Weapon/TreeBranch.png")
	self.mainColor = Color("8e715a")
	self.subColor = Color("7f6651")

func onAdd():
	GlobalInventory.equipWeapon(self)

func useSpecialAbility():
	SignalBus.spawnSceneOnPlayer.emit(skyfallAbility, afterSpawned)

func afterSpawned(node: Node2D) -> void:
	pass
