/mob
	var/next_speech = 0
	var/understand_category = "general"
	var/list/can_understand_speech = list("general")

/mob/proc/ScrambleSpeech(_msg)
	return "gabbles something completely unintelligible."

/mob/proc/CheckCanUnderstand(var/category)
	return (category in can_understand_speech)

/mob/verb/Say(_msg as text)

	set name = "Say"
	set category= "Communication"
	set desc = "Speak your mind! Use '/me' to emote and 'ooc' to speak on the global OOC channel."

	if(world.time < next_speech)
		return

	if(!_msg)
		_msg = input("What would you like to say? Use '/me' to emote. ") as text|null

	if(!_msg)
		return

	if(world.time < next_speech)
		return

	if(copytext(_msg,1,2) == "*")
		DoEmote(copytext(_msg, 2))
		return

	if(copytext(_msg,1,2) == "/")
		var/list/words = splittext(_msg," ")
		var/prefix = lowertext(copytext(words[1],2))
		words.Cut(1,2)
		var/list/chat_commands = get_chat_commands()
		if(prefix && chat_commands[prefix])
			var/sing/chat_command/command = chat_commands[prefix]
			if(command.CanInvoke(src))
				command.InvokeCommand(src, jointext(words, " "))
				return
		to_chat(src, STYLE_WARNING("Unknown command '[prefix]'. Try /help to see available commands."))
		return
	DoSay(_msg)

/mob/proc/DoOocMessage(_msg)
	_msg = format_string_for_speech(key, _msg)
	next_speech = world.time + 5
	for(var/client/player)
		player.ShowMessage("<b>OOC:</b> [_msg]")

/mob/proc/IsDead()
	return FALSE

/mob/proc/DoSay(_msg)
	_msg = format_string_for_speech("\The [GetVisibleName()]", _msg)
	next_speech = world.time + 5

	var/scramble_message
	if(IsDead())
		ShowDead(_msg)
	else
		for(var/mob/viewer in viewers(world.view, GET_TURF(src)))
			if(viewer.CheckCanUnderstand(understand_category))
				viewer.ShowMessage(_msg, MESSAGE_AUDIBLE)
			else
				if(!scramble_message)
					scramble_message = "<b>\The [GetVisibleName()]</b> [ScrambleSpeech(_msg)]"
				viewer.ShowMessage(scramble_message, MESSAGE_AUDIBLE)

/mob/proc/DoEmote(_msg)
	next_speech = world.time + 5
	_msg = sanitise_text(_msg)
	if(!_msg)
		return
	if(findtext(_msg, "^"))
		_msg = replacetext(_msg, "^", "<b>\the [GetVisibleName()]</b>")
	else
		_msg = "<b>\The [GetVisibleName()]</b> [_msg]"
	_msg = "<span class='notice'>[format_and_capitalise(_msg)]</span>"
	if(IsDead())
		ShowDead(copytext(_msg,1,120))
	else
		ShowNearby(_msg_3p = copytext(_msg,1,120))
		ShowNearby(_msg_3p = "([GetVisibleName()])")
		ShowNearby(_msg_3p = "<center><hr></center>")

/mob/proc/ShowDead(_msg)
	var/list/notified = list()
	for(var/thing in global.dead_mob_list)
		var/mob/deadite = thing
		if(deadite.client)
			notified += deadite.client
			deadite.ShowMessage("DEAD: \The [GetVisibleName()]: [_msg]")
	for(var/thing in (global.clients-notified))
		var/client/player = thing
		if(player.CheckAdminPermission(PERMISSIONS_MODERATOR))
			player.ShowMessage("DEAD: \The [GetVisibleName()]: [_msg]")
