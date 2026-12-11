# @tool, @icon, @static_unload
extends Node
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var scene_queue: Array[Node] = [];
var main_menu_scene: PackedScene = preload("uid://c1rig5donoa04");
# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
#    _ready()
#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
func push_scene(scene: PackedScene) -> void:
	var new_scene: Node = scene.instantiate();
	if !self.scene_queue.is_empty():
		self.pause_top_scene();
	self.add_child(new_scene);
	self.scene_queue.push_back(new_scene);

func remove_top_scene() -> void:
	var removed_scene: Node = self.scene_queue.pop_back();
	removed_scene.queue_free();
	self.resume_top_scene();

func pause_top_scene() -> void:
	self.scene_queue[-1].process_mode = Node.PROCESS_MODE_DISABLED;

func resume_top_scene() -> void:
	self.scene_queue[-1].process_mode = Node.PROCESS_MODE_INHERIT;

func replace_top_scene(packed_scene: PackedScene) -> void:
	var new_scene: Node = packed_scene.instantiate();
	var old_scene: Node = self.scene_queue.pop_back();
	old_scene.queue_free();
	self.add_child(new_scene);
	self.scene_queue.push_back(new_scene);

# remaining private methods
# remaining signal callbacks
# inner classes
