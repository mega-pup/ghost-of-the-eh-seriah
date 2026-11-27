extends CharacterBody2D
@onready var dialogue: Control = $dialogue

var current_obj = null
const SPEED = 300.0
var max
var cur_n
func interact():
	if current_obj:
		var co = current_obj
		var d = dialogue
		if pd.can_walk:
			cur_n = 0
			max = co.d_a.size()
			d.next_text(co.d_a[cur_n])
			d.start_text()
		else:
			cur_n += 1
			if cur_n <= max-1:
				d.next_text(co.d_a[cur_n])
			else:
				d.finish_text()

func walk():
	var directionx := Input.get_axis("ui_left", "ui_right")
	if directionx:
		velocity.x = directionx * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	var directiony := Input.get_axis("ui_up","ui_down")
	if directiony:
		velocity.y = directiony * SPEED
	else:
		velocity.y = move_toward(velocity.y,0,SPEED)
	
	move_and_slide()

func _physics_process(delta: float) -> void:
	if pd.can_walk:
		walk()

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("e"):
		interact()

func _on_area_2d_area_entered(area: Area2D) -> void:
	var thing = area.get_parent()
	if thing.is_in_group("obj") or thing.is_in_group("npc"):
		current_obj = thing
		print(current_obj)


func _on_area_2d_area_exited(area: Area2D) -> void:
	var thing = area.get_parent()
	if thing.is_in_group("obj") or thing.is_in_group("npc"):
		current_obj = null
		print(current_obj)
