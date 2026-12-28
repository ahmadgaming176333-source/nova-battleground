extends CanvasLayer

func _ready():
    var root = Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(root)
    var title = Label.new()
    title.text = "NOVA BATTLEGROUND   •   TRAINING ISLAND"
    title.position = Vector2(24,18)
    title.add_theme_font_size_override("font_size",22)
    title.add_theme_color_override("font_color",Color(0.9,0.95,1))
    root.add_child(title)
    var status = Label.new()
    status.text = "ALIVE  01     •     ZONE SAFE     •     WEAPON: RIFLE"
    status.position = Vector2(24,52)
    status.add_theme_font_size_override("font_size",16)
    status.add_theme_color_override("font_color",Color(0.75,0.9,0.75))
    root.add_child(status)
    _button(root,"↑",Vector2(112,520),"move_forward")
    _button(root,"↓",Vector2(112,630),"move_back")
    _button(root,"←",Vector2(35,575),"move_left")
    _button(root,"→",Vector2(190,575),"move_right")
    _button(root,"JUMP",Vector2(1030,570),"jump")
    _button(root,"FIRE",Vector2(1120,480),"fire")
    var hint = Label.new()
    hint.text = "Prototype controls • Desktop: WASD / Space / F"
    hint.position = Vector2(24,680)
    hint.add_theme_font_size_override("font_size",14)
    root.add_child(hint)

func _button(root: Control, caption: String, pos: Vector2, action: String):
    var b = Button.new()
    b.text = caption
    b.position = pos
    b.size = Vector2(68,58)
    b.modulate = Color(0.75,0.85,0.9,0.85)
    b.button_down.connect(func(): Input.action_press(action))
    b.button_up.connect(func(): Input.action_release(action))
    root.add_child(b)
