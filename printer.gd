extends Node

# Set printer scene as autoload if you want to change these from the inspector
@export var print_debug: bool = true
@export var print_warnings: bool = true
@export var colored_text: bool = true


func debug(src: Node, msg: String) -> void:
	if not print_debug:
		return
	if colored_text:
		print_rich(_format_rich_debug(src, msg))
	else:
		print(_format_debug(src, msg))


func warning(src: Node, msg: String) -> void:
	if print_warnings:
		printerr(_format_warning(src, msg))


func error(src: Node, msg: String) -> void:
	if print_warnings:
		printerr(_format_error(src, msg))
		get_tree().quit()


func _format_rich_debug(src: Node, msg: String) -> String:
	return "[color=#777777]" + _get_timestamp() + "[/color] "\
			+ _get_script_color(_get_src_name(src)) + "[" + _get_src_name(src)\
			+ "][/color] [color=#white]" + msg + "[/color]"


func _format_debug(src: Node, msg: String) -> String:
	return _get_timestamp() + " [" + _get_src_name(src) + "] " + msg


func _format_warning(src: Node, msg: String) -> String:
	return _get_timestamp() + " Warning! [" + _get_src_name(src) + "] " + msg


func _format_error(src: Node, msg: String) -> String:
	return _get_timestamp() + " ERROR! [" + _get_src_name(src) + "] " + msg


func _get_timestamp() -> String:
	return Time.get_time_string_from_system() + "."\
			+ str("%03d" % (Time.get_ticks_msec() % 1000))


func _get_src_name(src: Node) -> String:
	var script: Script = src.get_script()
	return script.get_path().get_file().split(".")[0]


func _get_script_color(src_name: String) -> String:
	match src_name:
		_:
			return "[color=#FF0000]"
