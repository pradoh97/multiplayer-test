class_name Player extends CharacterBody2D

const SPEED: float = 500

func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())

func _ready():
	add_to_group("player")
	$Camera2D.make_current()

func _physics_process(_delta: float) -> void:
	if !is_multiplayer_authority(): return

	velocity = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") * SPEED

	move_and_slide()

func apply_remote_transform(camera: Camera2D):
	$RemoteTransform2D.remote_path = camera.get_path()
