/datum/interface/skill_list
	var/obj/abstract/panel/master

/datum/interface/skill_list/New(atom/_owner)
	master = new(null, null, 240, 320)
	// Add skill elements, buttons, etc. to master
	..()

/datum/interface/skill_list/GetInterfaceTitle()
	return "Skill List"

/datum/interface/skill_list/Dispose()
	DISPOSE(master)
	return ..()

/datum/interface/skill_list/GetInterfaceWidth()
	return master.panel_width * master.CELL_SIZE

/datum/interface/skill_list/GetInterfaceHeight()
	return master.panel_height * master.CELL_SIZE

/datum/interface/skill_list/GetVisibleElements()
	return master
