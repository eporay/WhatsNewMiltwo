files = []
dir = environment_get_variable("APPDATA")
dir = string_replace_all(dir, "\\", "/")
dir = $"{dir}/saltshakerBT/ohMiltu"
if directory_exists(dir)
{
	var _fn = file_find_first($"{dir}/*.xda", fa_none)
	while _fn != ""
	{
		array_push(files, _fn)
		_fn = file_find_next()
	}
	file_find_close()
	
	var _fn = file_find_first($"{dir}/*.json", fa_none)
	while _fn != ""
	{
		array_push(files, _fn)
		_fn = file_find_next()
	}
	file_find_close()
}
if array_length(files) == 0
{
	with obj_setup
	{
		talklen = 0
		talkbuf = 0
		talkstr = "Oh, well uh... I don't see any files here that I can move over#to your new save data folder... Sorry!"
		image_index = 8
		talkcon = 1
		scr_soundeffect(sfx_setupMillyNext, random_range(0.85,1.15))
	}
	instance_destroy()
	exit
}

filesel = array_create(array_length(files), 0)
sel = 0
destroy = 0
fadespd = 0
fade = 0
image_alpha = 0
x = 24
y = 200
depth = -1000