# @tool, @icon, @static_unload
class_name ResolutionOptions
extends OptionButton
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var available_resolutions: Array[Vector2i] = [
	Vector2i(800, 1280),
	Vector2i(1280, 720),
	Vector2i(1280, 800),
	Vector2i(1280, 1024),
	Vector2i(1360, 768),
	Vector2i(1366, 768),
	Vector2i(1440, 900),
	Vector2i(1470, 956),
	Vector2i(1512, 982),
	Vector2i(1600, 900),
	Vector2i(1680, 1050),
	Vector2i(1920, 1080),
	Vector2i(1920, 1200),
	Vector2i(2560, 1080),
	Vector2i(2560, 1600),
	Vector2i(2560, 1440),
	Vector2i(2880, 1800),
	Vector2i(3440, 1440),
	Vector2i(3840, 2160),
	Vector2i(5120, 1440)
];

var resolutions_to_index_map: Dictionary[Vector2i, int] = {
	Vector2i(800, 1280): 0,
	Vector2i(1280, 720): 1,
	Vector2i(1280, 800): 2,
	Vector2i(1280, 1024): 3,
	Vector2i(1360, 768): 4,
	Vector2i(1366, 768): 5,
	Vector2i(1440, 900): 6,
	Vector2i(1470, 956): 7,
	Vector2i(1512, 982): 8,
	Vector2i(1600, 900): 9,
	Vector2i(1680, 1050): 10,
	Vector2i(1920, 1080): 11,
	Vector2i(1920, 1200): 12,
	Vector2i(2560, 1080): 13,
	Vector2i(2560, 1600): 14,
	Vector2i(2560, 1440): 15,
	Vector2i(2880, 1800): 16,
	Vector2i(3440, 1440): 17,
	Vector2i(3840, 2160): 18,
	Vector2i(5120, 1440): 19
};

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	for res in self.available_resolutions:
		self.add_item("%d x %d" % [res.x, res.y]);

	self.selected = self.resolutions_to_index_map[DisplayServer.window_get_size()];

	var item_selected_err := (
		self.item_selected.connect(_on_item_selected) as Error
	);

	if item_selected_err:
		push_error("Error when connecting to Resolution selection signal");

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks
func _on_item_selected(index: int) -> void:
	DisplayServer.window_set_size(self.available_resolutions[index]);
	self.get_tree().root.content_scale_size = self.available_resolutions[index];

# inner classes
