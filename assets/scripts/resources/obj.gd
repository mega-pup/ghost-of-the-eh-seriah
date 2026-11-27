extends Resource
class_name obj

@export var trigger_dialogue : bool = true
@export var give_shit : bool = false
@export var sprites : SpriteFrames
@export var give_money := 0
@export var diag_name : String = "usxo"


func get_dialogue():
	if trigger_dialogue:
		var file = FileAccess.open("res://assets/scripts/dialogues/" + diag_name + ".txt",FileAccess.READ)
		var content = file.get_as_text()
		var array = content.split("\n",false)
		var new_array = []
		for i in array:
			i = i.split(":",false)
			new_array.append(i)
		return new_array
