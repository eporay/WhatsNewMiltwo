var mky_down2 = global.mky_down2
var mky_up2 = global.mky_up2
var mky_up = global.mky_up 
var mky_down = global.mky_down
var mky_jump = global.mky_jump
var mky_jump2 = global.mky_jump2 
var mky_jump = global.mky_jump
var mky_left = global.mky_left
var mky_left2 = global.mky_left2
var mky_right = global.mky_right 
var mky_right2 = global.mky_left
var mky_slap2 = global.mky_slap2
var mky_slap = global.mky_slap 
var mky_taunt = global.mky_taunt
var mky_taunt2= global.mky_taunt2
var pky_jump = global.pky_jump
var pky_jump2 = global.pky_jump2 
var pky_up2 = global.pky_up2
var pky_up = global.pky_up 
var pky_down = global.pky_down
var pky_down2 = global.pky_down2
var pky_jump = global.pky_jump
var pky_left = global.pky_left
var pky_left2 = global.pky_left2
var pky_right = global.pky_right
var pky_right2 = global.mky_right2
if !fade
{
	fadespd = 0
	image_alpha = lerp(image_alpha, 1, 0.1)
	x = lerp(x, 128, 0.1)
}
else
{
	fadespd += 0.05
	image_alpha = approach(image_alpha, 0, fadespd)
	x -= fadespd*10
	if image_alpha <= 0 && destroy
	{
		instance_destroy()
		var _suc = 0, _total = 0
		for (var i = 0; i < array_length(files); i++)
		{
			if filesel[i]
			{
				show_debug_message($"transfering file: {files[i]}")
				
				var _og = $"{dir}/{files[i]}", _tar = $"{game_save_id}/ohMiltu/{files[i]}"
				if file_exists(_tar) //please just work idk man
				{
					var _d = $"{game_save_id}/transferbackup"
					if !directory_exists(_d)
						directory_create(_d)
					file_copy(_tar, $"{_d}/{files[i]}")
					file_delete(_tar)
				}
				file_copy(_og, _tar) //please just work idk man number two
				
				if file_exists(game_save_id+files[i])
				{
					show_debug_message($"transfered file successfully: {files[i]}")
					_suc++
				}
				else
					show_debug_message($"transfered file failed: {files[i]}")
				_total++
			}
		}
		var _str = ""
		if _total == _suc
			_str = "All files transfered successfully!"
		else if _total != _suc
			_str = $"{_suc} out of {_total} files transfered successfully.."
		else if _total > 0 && _suc <= 0
			_str = "No files were transfered.. Failed"
		if _str != ""
			instance_create(0,0,obj_setupMessage,{text: _str})
	}
	exit
}

var _l = array_length(files) //not doing -1 is intentional
var _m = pky_down2 - pky_up2
if _m == 0
	_m = mky_down2 - mky_up2
if _m != 0
	sel = wrap(sel+_m, 0, _l)
	
if mky_jump2 || pky_jump2
{
	if sel < _l
	{
		FMODevent_oneshot("event:/Sfx/General/dresser", room_width/2, room_height/2)
		filesel[sel] = !filesel[sel]
	}
	else
	{
		with obj_setup
		{
			talklen = 0
			talkbuf = 0
			talkstr = "Are you sure these are the files you want?#You can always redo this later but please#make sure you selected what you want by pressing No#and looking over the yellow ones!"
			image_index = 8
			talkcon = 0
			scr_soundeffect(sfx_setupMillyNext, random_range(0.85,1.15))
		}
		fade = true
		destroy = false
		instance_create(0,0,obj_setupTransferAsk)
	}
}