class_name DaysClass extends RefCounted
## The base class used for making the days code.
## This should be extended into a class called 'Days'


var main: Main


func _init(main_ref: Main) -> void:
	main = main_ref


func log_message(message: Variant, color := Color.GREEN) -> void:
	main.log_message(message, color)
