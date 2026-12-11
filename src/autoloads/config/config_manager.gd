# @tool, @icon, @static_unload
extends Node
# ## doc comment

# signals
signal saved
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var config := ConfigFile.new();

var video_config: VideoConfig = VideoConfig.new();
var audio_config: AudioConfig = AudioConfig.new();

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	self.add_child(video_config);

	var config_err := self.config.load("user://settings.cfg") as Error;
	if config_err:
		self.set_config();
		self.save();

	self.get_config();

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
func get_config() -> void:
	self.video_config.get_config(self.config);
	self.audio_config.get_config(self.config);

func set_config() -> void:
	self.video_config.set_config(self.config);
	self.audio_config.set_config(self.config);
	self.save();

func save() -> void:
	var save_error := self.config.save("user://settings.cfg") as Error;
	if save_error:
		push_error("Error while saving config file");
		return;

	saved.emit();

# remaining private methods
# remaining signal callbacks
# inner classes
