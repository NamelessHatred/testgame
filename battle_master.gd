extends Node

var guy_hp = 10;
var guy_atk = 8;
var badguy_hp = 10;
var badguy_atk = 5;

var counter = bool(0);
var turn = 0;

func get_damagedBadGuy():
		badguy_hp = badguy_hp - guy_atk
		
func get_damageGuy():
		guy_hp = guy_hp - badguy_atk

func end_of_guy():
		if guy_hp > 0:
			counter = 0			
		else:
			print("Хороший чел умер")
			return

func end_of_Badguy():
		if badguy_hp > 0:
			counter = 0
		else:
			print("Плохой чел умер")
			return

func next_turn():
		turn++1
		print(turn)
		if counter == 0:
			get_damagedBadGuy()
			counter = 1
			end_of_guy()
			end_of_Badguy()
			next_turn()
		else:
			get_damageGuy()
			counter = 0
			next_turn()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	next_turn()




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
