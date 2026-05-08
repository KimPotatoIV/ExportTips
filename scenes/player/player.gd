extends CharacterBody2D

"""
▶ @export 활용하기 ◀

1. 스크립트의 변수를 Inspector 창으로 노출시킴

2. 우선순위
	ㄴ 인스펙터 설정값 > 스크립트 초기값
	
3. @export
	ㄴ 특정 범위 없이 인스펙터에서 자유롭게 수정 가능
	
4. @export_range(최소, 최대, 단계)
	ㄴ 수치 범위를 제한하고 슬라이더 UI를 생성
	
5. @export_group("Movement Value")
	ㄴ Inspector 창에서 "Movement Value"라는 그룹으로 묶어 가독성을 높임
"""

@export_group("Movement Value")
@export_range(100.0, 3000.0, 10.0) var SPEED = 300.0
@export var JUMP_VELOCITY = -400.0

"""
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
"""

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
