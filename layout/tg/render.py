import pya, sys
lv = pya.LayoutView(); lv.load_layout("tg_x0p5.gds", True); lv.max_hier(); lv.zoom_fit()
lv.set_config("background-color", "#ffffff"); lv.save_image("tg_x0p5_layout.png", 1400, 900)
