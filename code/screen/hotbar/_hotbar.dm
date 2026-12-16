/obj/screen/hotbar
	icon_state = "blank"
	screen_loc = "CENTER,BOTTOM:4"
	var/const/HOTBAR_BOX_SIZE = 32
	var/const/HOTBAR_BOXES = 10
	var/list/hotbar_boxes = list()

/obj/screen/hotbar/Dispose()
	vis_contents.Cut()
	DISPOSE_LIST(hotbar_boxes)
	return ..()

/obj/screen/hotbar/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width = 0, _height = 0)

	_width  = HOTBAR_BOXES * HOTBAR_BOX_SIZE
	_height = HOTBAR_BOX_SIZE
	var/offset = (HOTBAR_BOX_SIZE / 2) -((HOTBAR_BOXES * HOTBAR_BOX_SIZE) / 2)
	for(var/i = 1 to HOTBAR_BOXES)
		var/index = i % 10
		var/obj/screen/button/hotbar_cell/bar_box = new(null, null, _owner, src, "<center>[index]</center>", HOTBAR_BOX_SIZE, HOTBAR_BOX_SIZE, index)
		bar_box.pixel_x = offset
		offset += HOTBAR_BOX_SIZE
		hotbar_boxes += bar_box
	vis_contents = hotbar_boxes
	. = ..()
