import pya, os
lyp=os.path.join(os.environ["PDK_ROOT"],"sky130A/libs.tech/klayout/tech/sky130A.lyp")
lv=pya.LayoutView(); lv.load_layout("adc_top.gds",True); lv.load_layer_props(lyp)
lv.set_config("background-color","#ffffff"); lv.set_config("grid-visible","true")
lv.max_hier(); lv.zoom_fit(); lv.save_image("adc_top_layout.png",3200,int(3200*180/600)+120)
