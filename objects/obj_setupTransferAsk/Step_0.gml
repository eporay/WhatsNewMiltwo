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
	sel = !sel

if mky_jump2 || pky_jump2
{
	if !instance_exists(obj_setupTransfer)
		sel = !sel
	fade = true
	if sel
	{
		with obj_setup
		{
			talklen = 0
			talkbuf = 0
			talkstr = "Please select what files you would like to migrate...#Press the file to toggle if you wanna migrate it!#Yellow means yes, white means no!"
			image_index = 7
			talkcon = 0
			scr_soundeffect(sfx_setupMillyNext, random_range(0.85,1.15))
		}
		if instance_exists(obj_setupTransfer)
			obj_setupTransfer.fade = true
		else
			instance_create(0,0,obj_setupTransfer)
	}
	else
	{
		if instance_exists(obj_setupTransfer)
			obj_setupTransfer.destroy = true
		with obj_setup
		{
			talknext++
			event_user(1)
		}
	}
}