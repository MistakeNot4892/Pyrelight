var/global/list/all_chat_commands
/proc/get_chat_commands()
	if(!global.all_chat_commands)
		global.all_chat_commands = list()
		for(var/sing/chat_command/command as anything in sys_singletons.GetSingletonsOfType(/sing/chat_command))
			global.all_chat_commands[command.prefix] = command
	return global.all_chat_commands

/sing/chat_command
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

/sing/chat_command/proc/Invoke(var/mob/invoker, var/text)
	return
