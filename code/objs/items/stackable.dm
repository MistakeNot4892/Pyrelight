/obj/item/stack
	abstract_type = /obj/item/stack
	stackable = TRUE
	maptext_x = 22
	maptext_y = -8

	var/stack_type
	var/amount = 1
	var/max_amount = 10
	var/single_name
	var/plural_name

/obj/item/stack/GetName(mob/_viewing, _skip_article = FALSE)
	if(amount == 1)
		if(_skip_article)
			return "[single_name]"
		return "\a [single_name]"
	return "\proper [amount] [plural_name]"

/obj/item/stack/UpdateIcon(_update_overlays, _regenerate_overlays)
	. = ..()
	if(icon_state == "inventory")
		maptext = STYLE_SMALLFONTS_OUTLINE(amount, 7, COLOR_WHITE, COLOR_BLACK)
	else
		maptext = null
	if(amount > 1)
		if(amount < max_amount / 2)
			icon_state = "[icon_state]_x2"
		else
			icon_state = "[icon_state]_x3"

/obj/item/stack/CanStackWith(obj/item/_other)
	return stack_type && istype(_other, stack_type) // && compare metadata

/obj/item/stack/CombineWith(obj/item/_other)
	if(!istype(_other, /obj/item/stack))
		return FALSE
	var/obj/item/stack/stack = _other
	if(stack.amount >= max_amount)
		return FALSE
	var/taken = stack.AddAmount(amount)
	RemoveAmount(taken)
	return TRUE

/obj/item/stack/proc/RemoveAmount(_amt)
	amount = max(0, amount - _amt)
	if(amount <= 0)
		DISPOSE(src)
	else
		UpdateIcon()

/obj/item/stack/proc/AddAmount(_amt)
	var/max_taken = max_amount - amount
	if(max_taken <= 0)
		return 0
	if(_amt > max_taken)
		_amt = max_taken
	amount += _amt
	UpdateIcon()
	return _amt

/obj/item/stack/debug
	name = "mysterious cubelet"
	single_name = "mysterious cubelet"
	plural_name = "mysterious cubelets"
	icon = 'icons/items/cubelet.dmi'
	stack_type = /obj/item/stack/debug
