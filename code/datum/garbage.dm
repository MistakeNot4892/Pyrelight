/datum
	var/gc_collected

/datum/proc/Dispose()
	return TRUE

/datum/proc/DisposeSelf()
	DISPOSE(src)
