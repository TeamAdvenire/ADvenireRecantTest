extends Item
class_name Bread


func _init() -> void:
	self.title = "Bread"
	self.description = "it is a piece of bread, honestly what do you expect?"
	self.origin = "from the bowels of wherever the hell bread comes from."
	self.icon = load("res://assets/items/Food/Bread alt.png")

func use():
	print('get eaten')
