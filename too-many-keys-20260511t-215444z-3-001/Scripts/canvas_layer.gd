extends CanvasLayer
var Upgrades = {
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Globals.upgrade == true:
		visible = true
		get_tree().paused = true
		
