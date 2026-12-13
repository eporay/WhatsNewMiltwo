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
	image_alpha = lerp(image_alpha, 1, 0.1)
	x = lerp(x, 128, 0.1)
}
else
{
	fadespd += 0.05
	image_alpha = approach(image_alpha, 0, fadespd)
	x -= fadespd*10
	if image_alpha <= 0
		instance_destroy()
	exit
}

var _m = pky_down2 - pky_up2
if _m == 0
	_m = mky_down2 - mky_up2
if _m != 0
	sel = wrap(sel+_m, 0, 3)

if sel >= 0 && sel <= 2
{
	var _m = pky_left + pky_right
	if _m == 0
		_m = mky_left + mky_right
	for (var i = 0; i < array_length(moving); i++)
		moving[i] = (sel == i) ? _m != 0 : 0
	if _m != 0
	{
		var _q = clamp(variable_global_get(val[sel])+_m/100, 0, 1)
		fmod_studio_event_instance_set_paused(screamSnd, 0)
		fmod_studio_event_instance_set_volume(screamSnd, _q * global.MasterVolume)
		variable_global_set(val[sel], clamp(variable_global_get(val[sel])+_m/100, 0, 1))
	}
	else
		fmod_studio_event_instance_set_paused(screamSnd, 1)
}
else if sel == 3 && (mky_jump2 || pky_jump2)
{
	fmod_studio_event_instance_set_paused(screamSnd, 1)
	fade = true
	with obj_setup
	{
		talknext++
		event_user(1)
	}
}