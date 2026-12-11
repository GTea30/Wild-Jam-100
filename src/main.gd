# @tool, @icon, @static_unload
class_name Main
extends Node
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var main_menu_scene: PackedScene = preload("uid://c1rig5donoa04");

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	SceneManager.push_scene(main_menu_scene);

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks
# inner classes
