
extends Node2D

const SAVE_PATH = "user://farm_save.cfg"

var coins = 120
var eggs = 0
var feed = 12
var chickens = 3
var coop_level = 1
var happiness = 90

var production_timer = 0.0
var message = "Welcome to Chicken Farm!"
var message_timer = 3.0

var font: Font

func _ready():
    font = ThemeDB.fallback_font
    load_game()
    queue_redraw()

func _process(delta):
    production_timer += delta
    message_timer = maxf(0.0, message_timer - delta)

    var interval = maxf(4.0, 12.0 - coop_level)

    if production_timer >= interval:
        production_timer = 0.0

        var produced = maxi(1, int(chickens * happiness / 100.0))
        eggs += produced

        message = "Your hens laid %d eggs!" % produced
        message_timer = 2.5

        save_game()
        queue_redraw()

func _draw():
    draw_farm_background()
    draw_header()
    draw_coop()
    draw_chickens()
    draw_information()
    draw_buttons()

    if message_timer > 0:
        draw_panel(40, 720, 400, 42, Color("#fff1c7"))
        draw_label(message, 52, 747, 14, Color("#57391f"))

func draw_farm_background():
    draw_rect(Rect2(0, 0, 480, 854), Color("#8fc66b"))

    for y in range(120, 690, 32):
        for x in range(8, 480, 40):
            draw_rect(
                Rect2(x, y, 5, 5),
                Color("#79b85e")
            )

    draw_rect(
        Rect2(0, 675, 480, 179),
        Color("#e8c98a")
    )

func draw_header():
    draw_panel(14, 14, 452, 88, Color("#f8dfaa"))

    draw_label(
        "CHICKEN FARM",
        28, 44, 23,
        Color("#57391f")
    )

    draw_label(
        "LEVEL %d" % coop_level,
        30, 76, 15,
        Color("#80532e")
    )

    draw_panel(270, 24, 182, 30, Color("#fff5d9"))
    draw_label(
        "COINS: %d" % coins,
        282, 45, 16,
        Color("#6a461f")
    )

    draw_panel(270, 61, 182, 30, Color("#fff5d9"))
    draw_label(
        "EGGS: %d" % eggs,
        282, 82, 16,
        Color("#6a461f")
    )

func draw_coop():
    # Coop body
    draw_rect(
        Rect2(155, 280, 170, 105),
        Color("#b86b3d")
    )

    draw_rect(
        Rect2(167, 290, 146, 83),
        Color("#d18a4d")
    )

    # Roof
    draw_rect(
        Rect2(145, 260, 190, 22),
        Color("#633f31")
    )

    draw_rect(
        Rect2(160, 230, 160, 32),
        Color("#b94c3e")
    )

    draw_rect(
        Rect2(175, 215, 130, 20),
        Color("#d46a4d")
    )

    # Door
    draw_rect(
        Rect2(220, 318, 38, 67),
        Color("#69452e")
    )

    draw_rect(
        Rect2(227, 326, 24, 59),
        Color("#382d27")
    )

    # Window
    draw_rect(
        Rect2(178, 305, 30, 27),
        Color("#8ed4e8")
    )

    draw_label(
        "HEN HOUSE",
        195, 252, 13,
        Color("#fff0c8")
    )

func draw_chickens():
    var positions = [
        Vector2(90, 400),
        Vector2(290, 410),
        Vector2(370, 340),
        Vector2(220, 465),
        Vector2(130, 490),
        Vector2(345, 480),
        Vector2(260, 355),
        Vector2(75, 450)
    ]

    for i in range(mini(chickens, positions.size())):
        draw_chicken(positions[i], i)

func draw_chicken(pos: Vector2, variant: int):
    var body = Color("#fff3d4")

    if variant % 3 == 1:
        body = Color("#c9824e")

    # Body
    draw_rect(
        Rect2(pos.x, pos.y + 8, 29, 19),
        body
    )

    # Head
    draw_rect(
        Rect2(pos.x + 8, pos.y, 17, 18),
        body
    )

    # Red comb
    draw_rect(
        Rect2(pos.x + 11, pos.y - 5, 5, 6),
        Color("#d84c3f")
    )

    draw_rect(
        Rect2(pos.x + 17, pos.y - 7, 5, 8),
        Color("#d84c3f")
    )

    # Beak
    draw_rect(
        Rect2(pos.x + 24, pos.y + 8, 7, 5),
        Color("#e9a33b")
    )

    # Eye
    draw_rect(
        Rect2(pos.x + 19, pos.y + 6, 3, 3),
        Color("#342c27")
    )

    # Legs
    draw_rect(
        Rect2(pos.x + 5, pos.y + 25, 4, 9),
        Color("#d88a32")
    )

    draw_rect(
        Rect2(pos.x + 21, pos.y + 25, 4, 9),
        Color("#d88a32")
    )

func draw_information():
    draw_panel(14, 616, 452, 92, Color("#f8dfaa"))

    draw_label(
        "YOUR FLOCK",
        28, 642, 17,
        Color("#57391f")
    )

    draw_label(
        "Chickens: %d" % chickens,
        28, 675, 16,
        Color("#57391f")
    )

    draw_label(
        "Happy: %d%%" % happiness,
        185, 675, 16,
        Color("#57391f")
    )

    draw_label(
        "Feed: %d" % feed,
        350, 675, 16,
        Color("#57391f")
    )

func draw_buttons():
    draw_button(14, 778, 105, "COLLECT", Color("#e9b957"))
    draw_button(129, 778, 105, "FEED", Color("#91c96c"))
    draw_button(244, 778, 105, "BUY HEN", Color("#f0a36d"))
    draw_button(359, 778, 107, "UPGRADE", Color("#91bde0"))

func draw_button(x, y, width, label, color):
    draw_panel(x, y, width, 62, color)

    var text_width = font.get_string_size(
        label,
        HORIZONTAL_ALIGNMENT_LEFT,
        -1,
        14
    ).x

    draw_label(
        label,
        x + (width - text_width) / 2.0,
        y + 38,
        14,
        Color("#49311f")
    )

func draw_panel(x, y, width, height, color):
    draw_rect(
        Rect2(x, y, width, height),
        Color("#80532e")
    )

    draw_rect(
        Rect2(x + 3, y + 3, width - 6, height - 6),
        color
    )

func draw_label(value, x, y, size, color):
    draw_string(
        font,
        Vector2(x, y),
        str(value),
        HORIZONTAL_ALIGNMENT_LEFT,
        -1,
        size,
        color
    )

func _input(event):
    var tapped = false
    var position = Vector2.ZERO

    if event is InputEventScreenTouch:
        if event.pressed:
            tapped = true
            position = event.position

    elif event is InputEventMouseButton:
        if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
            tapped = true
            position = event.position

    if not tapped:
        return

    if position.y >= 778:
        if position.x < 120:
            collect_eggs()

        elif position.x < 240:
            feed_chickens()

        elif position.x < 355:
            buy_chicken()

        else:
            upgrade_coop()

    elif position.y > 160 and position.y < 610:
        message = "Your chickens are enjoying the farm!"
        message_timer = 2.0

    queue_redraw()

func collect_eggs():
    if eggs <= 0:
        message = "No eggs yet!"
    else:
        var earned = eggs * 5
        coins += earned
        message = "Sold eggs for %d coins!" % earned
        eggs = 0

    message_timer = 2.5
    save_game()
    queue_redraw()

func feed_chickens():
    if feed <= 0:
        message = "No feed left!"
    else:
        feed -= 1
        happiness = mini(100, happiness + 8)
        message = "Your chickens are happy!"

    message_timer = 2.5
    save_game()
    queue_redraw()

func buy_chicken():
    var price = 50 + chickens * 25

    if coins < price:
        message = "Not enough coins!"
    elif chickens >= 8:
        message = "Upgrade your coop first!"
    else:
        coins -= price
        chickens += 1
        message = "New chicken purchased!"

    message_timer = 2.5
    save_game()
    queue_redraw()

func upgrade_coop():
    var price = coop_level * 150

    if coins < price:
        message = "Not enough coins!"
    elif coop_level >= 5:
        message = "Maximum coop level!"
    else:
        coins -= price
        coop_level += 1
        message = "Coop upgraded!"

    message_timer = 2.5
    save_game()
    queue_redraw()

func save_game():
    var config = ConfigFile.new()

    config.set_value("farm", "coins", coins)
    config.set_value("farm", "eggs", eggs)
    config.set_value("farm", "feed", feed)
    config.set_value("farm", "chickens", chickens)
    config.set_value("farm", "coop_level", coop_level)
    config.set_value("farm", "happiness", happiness)

    config.save(SAVE_PATH)

func load_game():
    var config = ConfigFile.new()

    if config.load(SAVE_PATH) != OK:
        return

    coins = int(config.get_value("farm", "coins", coins))
    eggs = int(config.get_value("farm", "eggs", eggs))
    feed = int(config.get_value("farm", "feed", feed))
    chickens = int(config.get_value("farm", "chickens", chickens))
    coop_level = int(config.get_value("farm", "coop_level", coop_level))
    happiness = int(config.get_value("farm", "happiness", happiness))
