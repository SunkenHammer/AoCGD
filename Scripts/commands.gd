class_name Commands extends RefCounted


var main: Main


func _init(main_ref: Main) -> void:
	main = main_ref


func id(code: String) -> Callable:
	main.profile.code = code
	main.profile.save()
	return main.log_message.bind("ID set")


func profile(prof_name: String) -> Callable:
	var action: Callable
	main.profile.save()
	if Profile.profile_exists(prof_name):
		action = main.log_message.bind("Switched to profile '%s'" % prof_name)
		main.profile = Profile.load_profile(prof_name)
	else:
		action = main.log_message.bind("Created new profile '%s'" % prof_name)
		main.profile = Profile.new(prof_name)
		main.profile.save()
	return action


func folder() -> Callable:
	OS.shell_open(ProjectSettings.globalize_path("user://Data"))
	return Callable()
