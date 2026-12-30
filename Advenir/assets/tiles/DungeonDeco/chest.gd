@tool
extends Node2D

enum chest_type {WOODEN, SILVER}

@export var saveWhenOpened = false

@export var item: GDScript
@export var chestType: chest_type:
	set(value):
		chestType = value
		_ready()

var itemReference := preload("res://assets/items/item.tscn")
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var interactable: Interactable = $Interactable

var isOpen = false

var containerData: ContainerData

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#
	if saveWhenOpened:
		containerData = load("user://containerData.tres")
		if containerData:
			isOpen = containerData.chestDict.get(get_path())
	check_and_set_type()
	animated_sprite_2d.pause()
	if isOpen:
		interactable.visible = false
		animated_sprite_2d.set_frame_and_progress(5, 1)
	else:
		animated_sprite_2d.set_frame_and_progress(0,0)


func _on_interactable_is_interacted_with() -> void:
	print(get_path())
	if !isOpen:
		check_and_set_type()
		interactable.visible = false
		isOpen = true
		interactable.visible = false
		if saveWhenOpened:
			containerData = load("user://containerData.tres")
			if !containerData:
				containerData = ContainerData.new()
			containerData.chestDict.get_or_add(get_path(), true)
	
			var error := ResourceSaver.save(containerData, "user://containerData.tres")
			if error:
				print("An error happened while saving data: ", error)
			print("davta saved for chest")


func _on_animated_sprite_2d_animation_finished() -> void: # Disappear after a while? 
	pass


func _on_animated_sprite_2d_frame_changed() -> void:
	if animated_sprite_2d.frame == 5:
		var newItem = itemReference.instantiate()
		newItem.itemReference = item
		add_sibling(newItem)
		newItem.transform = transform

func check_and_set_type():
	if chestType == chest_type.WOODEN:
		animated_sprite_2d.play("woodChestOpen")
	elif chestType == chest_type.SILVER:
		animated_sprite_2d.play("silverChestOpen")
