var/global/list/all_chat_commands
/proc/get_chat_commands()
	if(!global.all_chat_commands)
		global.all_chat_commands = list()
		for(var/sing/chat_command/command as anything in sys_singletons.GetSingletonsOfType(/sing/chat_command))
			global.all_chat_commands[command.prefix] = command
	return global.all_chat_commands

/sing/chat_command
	abstract_type = /sing/chat_command
	var/prefix
	var/usage
	var/description
	var/required_permissions = 0

/sing/chat_command/proc/CanInvoke(var/mob/invoker)
	if(!invoker.client)
		return FALSE
	if(required_permissions && !invoker.client.CheckAdminPermission(required_permissions))
		return FALSE
	return TRUE

/sing/chat_command/proc/InvokeCommand(var/mob/invoker, var/text)
	return

/sing/chat_command/help
	prefix = "help"
	usage = "/help"

/sing/chat_command/help/InvokeCommand(mob/invoker, text)
	. = ..()
	to_chat(invoker, STYLE_NOTICE("Command list:"))
	for(var/sing/chat_command/cmd as anything in sys_singletons.GetSingletonsOfType(/sing/chat_command))
		if(cmd == src)
			continue
		to_chat(invoker, STYLE_NOTICE("[cmd.usage]: [cmd.description]"))

/sing/chat_command/stats
	prefix = "stats"
	usage = "/stats"
	description = "List your current stats."

/sing/chat_command/stats/InvokeCommand(mob/invoker, text)
	. = ..()
	invoker.ShowStats(invoker)
