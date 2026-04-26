/sing/serde_handler/json/LoadData(_load_location)
	. = list()
	if(fexists(_load_location))
		try
			. = json_decode(safe_file_to_text(_load_location))
		catch(var/exception/_error)
			to_log("Got exception during JSON handler load: [_error]")

/sing/serde_handler/json/SaveData(list/_data, _save_location)
	try
		text2file(json_encode(_data), _save_location)
	catch(var/exception/_error)
		. = list()
		to_log("Got exception during JSON handler save: [_error]")
