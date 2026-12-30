extends CharacterBody2D

@export var speed := 75
@export var runSpeed := 125

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var left: CollisionShape2D = $SwordHitbox/Left
@onready var right: CollisionShape2D = $SwordHitbox/Right
@onready var down: CollisionShape2D = $SwordHitbox/Down
@onready var up: CollisionShape2D = $SwordHitbox/Up
@onready var camera_2d: Camera2D = $Camera2D
@onready var animation_player: AnimationPlayer = $AnimatedSprite2D/AnimationPlayer

@export var spawnPosition: Transform2D
@export var currentHeatlh: float = 100 :
	set(newValue):
		if newValue <= 0:
			newValue = 0
			playerDeath()
		if newValue > 100:
			newValue = 100
		currentHeatlh = newValue
		SignalBus.healthChanged.emit(newValue)

var attacking: bool = false

var canAttack: bool = true

var comboCount := 0

var comboTimer := Timer.new()

var isPaused: bool = false

var magicMenuOpen: bool = false

var isFalling: bool = false

var movementEnabled = true

var next_attack_queued: bool = false  # <-- New flag for queuing next attack

const SAVE_PATH := "user://player_data.tres"

func saveGame():
	var data := PlayerData.new()
	data.health = currentHeatlh
	data.position = position
	data.world = SceneManager.current_scene
	data.mana = SignalBus._currentMana
	for item in GlobalInventory.items:
		data.items.append(item.get_script())
	var error := ResourceSaver.save(data, SAVE_PATH)
	if error:
		print("An error happened while saving data: ", error)
	print("data saved")

func loadGame():
	var data:PlayerData = load(SAVE_PATH)
	if data:
		print("data loaded")
		currentHeatlh = data.health
		position = data.position
		SignalBus._currentMana = data.mana
		for item in data.items:
			GlobalInventory.addItem(item.new())

func dataTile(type, data):
	if type == SignalBus.tileType.FALLING:
		movementEnabled = false
		set_collision_mask_value(1, false)
		isFalling = true
	elif type == SignalBus.tileType.NONE and isFalling:
		isFalling = false
		movementEnabled = true
		set_collision_mask_value(1, true)

func damage(ammount) -> float:
	currentHeatlh -= ammount
	animation_player.play("damageFlash")
	if currentHeatlh < 0:
		return ammount - currentHeatlh
	return ammount

func playerDeath() -> void:
	movementEnabled = false
	SignalBus.playerDied.emit()
	SignalBus.pause.emit(true)
	animated_sprite_2d.play("player_death")

func onPlayerRespawn() -> void:
	SignalBus.pause.emit(false)
	currentHeatlh = 100
	transform = spawnPosition
	movementEnabled = true
	animated_sprite_2d.play("player_run_forward")

func _ready() -> void:
	spawnPosition = transform
	if !SignalBus.is_connected("playerRespawn", onPlayerRespawn):
		SignalBus.playerRespawn.connect(onPlayerRespawn)
	if !SignalBus.is_connected("pause", pause):
		SignalBus.pause.connect(pause)
	if !SignalBus.is_connected("setPlayerPosition", setPlayerPosition):
		SignalBus.setPlayerPosition.connect(setPlayerPosition)
	if !SignalBus.is_connected("spawnSceneOnPlayer", spawnScene):
		SignalBus.spawnSceneOnPlayer.connect(spawnScene)
	if !SignalBus.is_connected("tileDataStandingOn", dataTile):
		SignalBus.tileDataStandingOn.connect(dataTile)
	if !SignalBus.is_connected("saveGame", saveGame):
		SignalBus.saveGame.connect(saveGame)
	if !GlobalInventory.is_connected("weaponChanged", weaponChanged):
		GlobalInventory.weaponChanged.connect(weaponChanged)
	if !SignalBus.is_connected("openMagic", onMagicMenu):
		SignalBus.openMagic.connect(onMagicMenu)
	weaponChanged(GlobalInventory.getEquippedWeapon())
	self.call_deferred("loadGame")

func spawnScene(scene: PackedScene, callback: Callable):
	var sceneReturned = scene.instantiate()
	sceneReturned.position = position
	get_parent().add_child(sceneReturned)
	callback.call(sceneReturned)

func weaponChanged(newWeapon: Weapon) -> void:
	animated_sprite_2d.material.set_shader_parameter("color1", newWeapon.mainColor)
	animated_sprite_2d.material.set_shader_parameter("color2", newWeapon.subColor)

func _physics_process(_delta: float) -> void:
	var direction := Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	)

	if movementEnabled and !isPaused and !attacking:
		if direction.length() > 1.0:
			direction = direction.normalized()
		velocity = (runSpeed if Input.is_action_pressed("run") else speed) * direction
		doAnimation(direction)

	if isFalling:
		velocity.y += 980 * _delta

	if velocity != Vector2.ZERO:
		SignalBus.playerPositionUpdated.emit(global_position)
		if !isPaused:
			move_and_slide()

func doAnimation(v: Vector2) -> void:
	if Input.is_action_pressed("run"):
		if v.y > 0 and v.x == 0:
			animated_sprite_2d.play("player_run_forward")
		elif v.y < 0 and v.x == 0:
			animated_sprite_2d.play("player_run_back")
		elif v.x > 0:
			animated_sprite_2d.play("player_run_right")
		elif v.x < 0:
			animated_sprite_2d.play("player_run_left")
	else:
		if v.y > 0 and v.x == 0:
			animated_sprite_2d.play("player_walk_forward")
		elif v.y < 0 and v.x == 0:
			animated_sprite_2d.play("player_walk_back")
		elif v.x > 0:
			animated_sprite_2d.play("player_walk_right")
		elif v.x < 0:
			animated_sprite_2d.play("player_walk_left")
	if v.is_zero_approx():
		var current = animated_sprite_2d.animation
		if current.contains("forward"):
			animated_sprite_2d.play("player_walk_forward")
		elif current.contains("back"):
			animated_sprite_2d.play("player_walk_back")
		elif current.contains("right"):
			animated_sprite_2d.play("player_walk_right")
		elif current.contains("left"):
			animated_sprite_2d.play("player_walk_left")
		animated_sprite_2d.set_frame_and_progress(0, 0)
		animated_sprite_2d.pause()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"):
		if isPaused:
			return

		if attacking:
			# start next atk
			next_attack_queued = true
			return

		startAttack()

func startAttack():
	attacking = true
	canAttack = false
	movementEnabled = false
	velocity = Vector2.ZERO

	match comboCount:
		0: playAttackAnimation("player_attack_")
		1: playAttackAnimation("combo_1_")
		2: playAttackAnimation("combo_2_")
		_:
			resetCombo()
			return

	comboCount += 1

	if is_instance_valid(comboTimer):
		comboTimer.queue_free()
	comboTimer = Timer.new()
	comboTimer.wait_time = 1.0
	comboTimer.one_shot = true
	add_child(comboTimer)
	comboTimer.timeout.connect(resetCombo)
	comboTimer.start()

func playAttackAnimation(prefix: String):
	if animated_sprite_2d.animation.contains("forward"):
		down.disabled = false
		animated_sprite_2d.play(prefix + "forward")
	elif animated_sprite_2d.animation.contains("back"):
		up.disabled = false
		animated_sprite_2d.play(prefix + "back")
	elif animated_sprite_2d.animation.contains("right"):
		right.disabled = false
		animated_sprite_2d.play(prefix + "right")
	elif animated_sprite_2d.animation.contains("left"):
		left.disabled = false
		animated_sprite_2d.play(prefix + "left")

func _on_animation_finished() -> void:
	if attacking:
		if next_attack_queued and comboCount < 3:
			# reason why we do it is ti start the next attgack queue instantly
			next_attack_queued = false
			startAttack()
		else:
			# no queued attack, end combo
			attacking = false
			canAttack = true
			movementEnabled = true
			up.disabled = true
			down.disabled = true
			left.disabled = true
			right.disabled = true

func resetCombo():
	# instead ofa ttackin ontop of itself, waits till the attack is fully done
	comboCount = 0
	attacking = false
	canAttack = true
	movementEnabled = true
	up.disabled = true
	down.disabled = true
	left.disabled = true
	right.disabled = true
	next_attack_queued = false 

func pause(value) -> void:
	isPaused = value
	movementEnabled = !value

	if value:
		attacking = false
		up.disabled = true
		down.disabled = true
		left.disabled = true
		right.disabled = true
		if !magicMenuOpen:
			animated_sprite_2d.pause()
	else:
		animated_sprite_2d.play()

func setPlayerPosition(position: Transform2D) -> void:
	self.global_transform = position
	camera_2d.reset_smoothing()

func onMagicMenu(trueFalse: bool) -> void:
	magicMenuOpen = trueFalse
	if trueFalse:
		animated_sprite_2d.play("magic_idle_hold")
	else:
		animated_sprite_2d.play("player_walk_forward")
