extends CharacterBody2D

const GRAVITY: float = 1000.0
const MAX_VEL: float = 600.0
const FLAP_SPEED: float = -500.0
var flying : bool = false
var falling : bool = false
const START_POS = Vector2(100, 400)

# Called when the node enters the scene tree for the first time.
func _ready():
	reset()

func reset():
	falling = false
	flying = false
	position = START_POS
	rotation = 0

func _physics_process(delta):
	if flying or falling:
		velocity.y += GRAVITY * delta
		velocity.y = min(velocity.y, MAX_VEL)
		if flying:
			rotation = deg_to_rad(velocity.y * 0.05)
			$AnimatedSprite2D.play()
		elif falling:
			rotation = PI/2
			$AnimatedSprite2D.stop()
		move_and_collide(velocity * delta)
	else:
		$AnimatedSprite2D.stop()
		
func flap():
	velocity.y = FLAP_SPEED
# Called every frame. 'delta' is the elapsed time since the previous frame.
