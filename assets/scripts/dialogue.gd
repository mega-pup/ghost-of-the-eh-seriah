extends Control

@onready var text: RichTextLabel = $text
@onready var faces: AnimatedSprite2D = $AnimatedSprite2D
var tween : Tween
var data = ["1","bom thiaaaaa de usxzoooooo"]

func next_text(new_data):
	text.visible_ratio = 0
	data = new_data
	text.text = data[1]
	var face = int(data[0])
	faces.frame = face
	if tween:
		tween.kill()
	
	tween = create_tween()
	tween.tween_property(text,"visible_ratio",1,0.5)
	

func start_text():
	self.show()
	pd.can_walk = false

func finish_text():
	self.hide()
	pd.can_walk = true
