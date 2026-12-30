extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export var sceneToGo := SceneManager.DeScenes.OVERWORLD

func _on_interactable_is_interacted_with() -> void:
	animated_sprite_2d.play("openDoor")
	SignalBus.changeScene.emit(sceneToGo, goneThroughDoor)
	
static func goneThroughDoor(scene: Node2D):
	if(scene.has_method("readyThroughDoor")):
		scene.readyThroughDoor()

func _ready() -> void:
	animated_sprite_2d.pause()

func closeDoorAnimation():
	animated_sprite_2d.play("closeDoor")
