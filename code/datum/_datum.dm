/datum
	var/abstract_type
	var/__uid
	var/__serde_payload

/datum/proc/Deserialize()
	if(!__serde_payload)
		return
	try
		PreloadFromSerdePayload()
	catch(var/exception/_error)
		to_log("Got exception during Deserialize(): [_error]")

/datum/proc/GetSkippedSerdeVars()
	var/static/list/skip_serde = list(
		nameof(/datum::type) // type cannot be set post-creation (afaik)
	)
	return skip_serde

/datum/proc/PreloadFromSerdePayload()
	var/skip = GetSkippedSerdeVars()
	for(var/varname in __serde_payload)
		if(varname in skip)
			continue
		if(varname in vars)
			vars[varname] = __serde_payload[varname]

/datum/proc/Serialize()
	return list((nameof(/datum::type)) = GetSerializedType())

/datum/proc/GetSerializedType()
	return type

/datum/proc/GetUID()
	if(isnull(__uid))
		__uid = "\ref[src]"
	return __uid

/datum/proc/GetVars()
	return vars?.Copy() // allows use of Swap() and avoids accidental mutation 

/datum/proc/SetVar(_var_name, _var_value)
	vars[_var_name] = _var_value

/datum/proc/GetName(mob/_viewing, _skip_article = FALSE)
	if(_skip_article)
		return "[src]"
	return "\a [src]"
