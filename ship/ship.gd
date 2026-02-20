extends Sprite2D

class_name Ship

const normal_rotation_x = Basis(Vector3i(1,0,0),Vector3i(0,0,-1), Vector3i(0,1,0))
const reverse_rotation_x = Basis(Vector3i(1,0,0),Vector3i(0,0,1), Vector3i(0,-1,0))
const normal_rotation_y = Basis(Vector3i(0,0,-1),Vector3i(0,1,0), Vector3i(1,0,0))
const reverse_rotation_y = Basis(Vector3i(0,0,1),Vector3i(0,1,0), Vector3i(-1,0,0))
const normal_rotation_z = Basis(Vector3i(0,1,0),Vector3i(-1,0,0), Vector3i(0,0,1))
const reverse_rotation_z = Basis(Vector3i(0,-1,0),Vector3i(1,0,0), Vector3i(0,0,1))

// TODO preload texture

var rotation_matrix := Basis.IDENTITY

func _ready() -> void:
	scale = Vector2(0.5, 0.5) #For cube testing
	set_oriented_texture(rotation_matrix)

func update_orientation():
	set_oriented_texture(rotation_matrix)

func set_oriented_texture(orientation: Basis):
	var front
	match orientation.z:
		Vector3.BACK: front = "back"
		Vector3.RIGHT: front = "right"
		Vector3.LEFT: front = "left"
		Vector3.FORWARD: front = "forward"
		Vector3.UP: front = "up"
		Vector3.DOWN: front = "down"
	var top
	match orientation.y:
		Vector3.BACK: top = "back"
		Vector3.RIGHT: top = "right"
		Vector3.LEFT: top = "left"
		Vector3.FORWARD: top = "forward"
		Vector3.UP: top = "up"
		Vector3.DOWN: top = "down"

	set_named_texture(front + "_" + top)

func set_named_texture(oriantation_name: String):
	texture = load("res://ship/cube/" + oriantation_name + ".png")

func global_normal_rotate_x():
	rotation_matrix = normal_rotation_x * rotation_matrix
	update_orientation()

func global_reverse_rotate_x():
	rotation_matrix = reverse_rotation_x * rotation_matrix
	update_orientation()

func global_normal_rotate_y():
	rotation_matrix = normal_rotation_y * rotation_matrix
	update_orientation()

func global_reverse_rotate_y():
	rotation_matrix = reverse_rotation_y * rotation_matrix
	update_orientation()

func global_normal_rotate_z():
	rotation_matrix = normal_rotation_z * rotation_matrix
	update_orientation()

func global_reverse_rotate_z():
	rotation_matrix = reverse_rotation_z * rotation_matrix
	update_orientation()
	
func relativ_normal_rotate_x():
	rotation_matrix = rotation_matrix * normal_rotation_x
	update_orientation()

func relativ_reverse_rotate_x():
	rotation_matrix = rotation_matrix * reverse_rotation_x
	update_orientation()

func relativ_normal_rotate_y():
	rotation_matrix = rotation_matrix * normal_rotation_y
	update_orientation()

func relativ_reverse_rotate_y():
	rotation_matrix = rotation_matrix * reverse_rotation_y
	update_orientation()

func relativ_normal_rotate_z():
	rotation_matrix = rotation_matrix * normal_rotation_z
	update_orientation()

func relativ_reverse_rotate_z():
	rotation_matrix = rotation_matrix * reverse_rotation_z
	update_orientation()

func set_at_position(layer: int, pos: Vector2):
	position = pos
	z_index = 2 * layer + 1

func focus():
	self_modulate.a = 1

func unfocus():
	self_modulate.a = 0.25

func update_focus(isFocus: bool):
	if (isFocus):
		focus()
	else:
		unfocus()
