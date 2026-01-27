/proc/safe_file_to_text(filename)
	if(fexists(filename))
		try
			. = file2text(filename)
		catch(var/exception/E)
			to_log("Exception when loading file to text: [E]")
