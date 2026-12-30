extends AnimatedSprite2D

@export var saveWhenOpened = false

@export var item: GDScript

var itemReference := preload("res://assets/items/item.tscn")

var containerData: ContainerData

func _ready() -> void:
	play("break")
	pause()
	if saveWhenOpened:
		containerData = load("user://containerData.tres")
		if containerData:
			if containerData.potDict.get(get_path()):
				queue_free()


func _on_enemie_enemie_defeated() -> void:
	play("break")


func _on_animation_finished() -> void:
	var newItem = itemReference.instantiate()
	newItem.itemReference = item
	add_sibling(newItem)
	newItem.transform = transform
	queue_free()
	if saveWhenOpened:
			containerData = load("user://containerData.tres")
			if !containerData:
				containerData = ContainerData.new()
			containerData.potDict.get_or_add(get_path(), true)
	
			var error := ResourceSaver.save(containerData, "user://containerData.tres")
			if error:
				print("An error happened while saving data: ", error)
			print("davta saved for pot")
