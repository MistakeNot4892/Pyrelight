/obj/screen/inventory
	screen_loc = "10:0,10:0"
	var/obj/screen/header/header
	var/list/inv_boxes      = list()
	var/const/INV_ROWS      = 3
	var/const/INV_COLUMNS   = 6
	var/const/INV_CELL_SIZE = 32

/obj/screen/inventory/Dispose()
	DISPOSE_LIST(inv_boxes)
	DISPOSE_NULL(header)
	vis_contents.Cut()
	return ..()

/obj/screen/inventory/SetScreenLoc(_tx, _ty, _px, _py)
	. = ..()
	to_world("ough [_tx] [_ty] [_px] [_py] [screen_loc]")

/obj/screen/inventory/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width = 0, _height = 0)

	_width  = INV_COLUMNS * INV_CELL_SIZE
	_height = 16 + (INV_ROWS * INV_CELL_SIZE)

	. = ..()

	var/offset_x = 0
	var/offset_y = -16
	for(var/iy in 1 to INV_ROWS)
		for(var/ix in 1 to INV_COLUMNS)
			var/obj/screen/inventory_slot/inv = new(null, null, _owner, src, null, INV_CELL_SIZE, INV_CELL_SIZE)
			inv.pixel_x = offset_x
			inv.pixel_y = offset_y
			inv_boxes += inv
			offset_x += INV_CELL_SIZE
		offset_x = 0
		offset_y -= INV_CELL_SIZE
	vis_contents = inv_boxes
	header = new(_loc, _mat, _owner, src, "Inventory", _width, _height)
	header.pixel_y = -80
	vis_contents += header
