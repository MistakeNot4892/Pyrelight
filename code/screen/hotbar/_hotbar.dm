/obj/abstract/hotbar
	screen_loc = "CENTER,BOTTOM:4"
	var/const/HOTBAR_BOX_SIZE = 32
	var/const/HOTBAR_BOXES = 10
	var/list/hotbar_boxes = list()

/obj/abstract/hotbar/Dispose()
	. = ..()
	vis_contents.Cut()
	DISPOSE_LIST(hotbar_boxes)

/obj/abstract/hotbar/Initialise(atom/_loc, _mat, mob/_owner)
	var/offset = (HOTBAR_BOX_SIZE / 2) -((HOTBAR_BOXES * HOTBAR_BOX_SIZE) / 2)
	for(var/i = 1 to HOTBAR_BOXES)
		var/index = i % 10
		var/obj/screen/hotbar/bar_box = new(null, null, _owner, null, "<center>[index]</center>", HOTBAR_BOX_SIZE, HOTBAR_BOX_SIZE, index)
		bar_box.pixel_x = offset
		offset += HOTBAR_BOX_SIZE
		hotbar_boxes += bar_box
	vis_contents = hotbar_boxes
	. = ..()

/obj/screen/hotbar
	name = "hotbar"
	icon = 'icons/screen/hotbar.dmi'
	icon_state = "box"
	maptext_y = -8
	var/index

/obj/screen/hotbar/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width, _height, _hotbar_index)
	. = ..()
	index = _hotbar_index

/obj/screen/hotbar/OnClick(params)
	to_chat(owner, "Hotbar clicked on: [index]")
	return ..()
