if os_type == os_windows
{
	var _d = environment_get_variable("APPDATA")
	_d = $"{_d}\\saltshakersBT\\ohMiltu"
	if directory_exists(_d)
	{
		
	}
	show_debug_message(_d)
}