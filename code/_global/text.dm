// todo
/proc/trim_spaces(var/message = "")
	if(!message || message == "")
		return ""
	return message

/proc/sanitise_text(var/message = "", var/max_length = 200)

	// Trim down to size.
	message = copytext(message,1,max_length)

	// Remove HTML tags.
	message = replacetext(message, "<", "")
	message = replacetext(message, ">", "")

	// Remove trailing spaces.
	message = trim_spaces(message)
	return message

/proc/capitalise(var/message = "")
	return "[uppertext(copytext(message,1,2))][copytext(message,2)]"

/proc/format_and_capitalise(var/message = "")
	message = capitalise(message)
	if(!(copytext(message, length(message)) in list("!","?",".")))
		message += "."
	return message

/proc/format_string_for_speech(var/speaker, var/message)
	message = format_and_capitalise(sanitise_text(copytext(message,1,120)))
	var/speak_verb = "says"
	var/ending = copytext(message, length(message))
	if(ending == "!")
		speak_verb = "exclaims"
		message = "<b>[message]</b>"
	else if(ending == "?")
		speak_verb = "asks"
	var/speaker_name = speaker
	if(istype(speaker, /atom))
		var/atom/thing = speaker
		speaker_name = "\the [thing.GetVisibleName()]"
	return "<span class='notice'><b>[capitalise(speaker_name)]</b> [speak_verb], \"<span class='speech'>[message]</span>\"</span>"
