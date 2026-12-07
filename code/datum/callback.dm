// With reference to Nebula's copy of Kearel's timers/callbacks.

#define GLOBAL_PROC "global_proc"
#define CALLBACK_INVOCATION                           \
if (!owner)                                           \
{                                                     \
	return;                                           \
}                                                     \
if(owner == GLOBAL_PROC)                              \
{                                                     \
	return call(proc_to_call)(arglist(arguments));    \
}                                                     \
return call(owner, proc_to_call)(arglist(arguments));

/datum/callback
	var/datum/owner = GLOBAL_PROC
	var/proc_to_call
	var/list/arguments

/datum/callback/New(_calling, _proc, ...)
	if (_calling)
		owner = _calling
	proc_to_call = _proc
	if (length(args) > 2)
		arguments = args.Copy(3)

/datum/callback/proc/Invoke(...)
	CALLBACK_INVOCATION

/datum/callback/proc/InvokeAsync(...)
	set waitfor = FALSE
	CALLBACK_INVOCATION

#undef CALLBACK_INVOCATION
#undef GLOBAL_PROC