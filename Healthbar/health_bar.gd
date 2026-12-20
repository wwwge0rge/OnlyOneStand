extends TextureProgressBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_value = GlobalVar.PlayerMaxHealth
	value = GlobalVar.PlayerCurrentHealth
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	value = GlobalVar.PlayerCurrentHealth
