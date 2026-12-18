/obj/screen/bar/menu
	screen_loc = "CENTER,BOTTOM:40"

/obj/screen/bar/menu/CreateBarElements()
	. = list(
		new /obj/screen/button/toggle_inventory(null, null, owner, src, "<center>I</center>", hotbar_box_size, hotbar_box_size),
		new /obj/screen/button/show_skills(null, null, owner, src, "<center>P</center>", hotbar_box_size, hotbar_box_size)
	)
