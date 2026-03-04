extends CharacterBody2D


var direction: Vector2
var speed: int = 150

func _physics_process(delta: float) -> void:
	# Get direction from input
	direction = Input.get_vector("left", "right", "up", "down")
	
	# Set velocity based on direction
	velocity = direction * speed
	
	# Move the character
	move_and_slide()
	
	# Update animation
	animation()

func animation():
	if direction != Vector2.ZERO:
		$AnimatedSprite2D.flip_h = direction.x > 0
		if direction.x != 0:
			$AnimatedSprite2D.animation = "LeftWalking"
		else:
			if direction.y < 0:
				$AnimatedSprite2D.animation = "UpWalking"
			elif direction.y > 0:
				$AnimatedSprite2D.animation = "DownWalking"
	else:
		$AnimatedSprite2D.frame = 0
		
