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
with obj_player
{
	state = -4
	hsp = 0
	vsp = 0
	x = -200
	y = -200
}
y = lerp(y, yf, 0.33)
image_angle = lerp(image_angle, image_anglef, 0.33)
image_yscale = lerp(image_yscale, image_yscalef, 0.33)
statetimer = max(statetimer-1, -1)
black = approach(black, state < 7, 1/120)
if statetimer == 0
{
	state++
	if state == 1
		scr_soundeffect(sfx_setupMillyAppear, 0.9)
	if state == 3 || state == 5
	{
		image_index = 1
		var _s = scr_soundeffect(sfx_setupMillyBlink, state == 3 ? 1.1 : 0.9)
		audio_sound_set_track_position(_s, 0.08)
		statetimer = 5
	}
	else if state == 4
	{
		image_index = 0
		statetimer = 5
	}
	else if state == 6
	{
		image_index = 0
		statetimer = 80
	}
	else if state == 7
	{
		scr_music(mu_setup, false)
		image_index = 2
	}
	else
		statetimer = -1
}
if state == 1
{
	vsp -= 0.7
	yy += vsp
	if yy <= 500
	{
		state++
		statetimer = 100
		vsp *= 0.75
	}
}
else if state == 2
{
	if vsp < 0
		vsp += 0.66
	vsp += 0.6
	yy += vsp
	if yy >= 500
	{
		yy = 500
		vsp *= -0.9
		if vsp < -2
			scr_soundeffect(sfx_setupMillyLand, random_range(0.9,1.1))
		else
			vsp = 0
	}
}
else if state == 7
{
	vsp += 0.6
	yy += vsp
	if yy >= 500
	{
		yy = 500
		vsp *= -0.6
	}
	
	var _oldtime = time
	time = audio_sound_get_track_position(global.music) * (118 / 60)
	if floor(time/8) != floor(_oldtime/8)
	{
		bgpickseltrans = 1
		bgpickselold = bgpicksel
		while bgpickselold == bgpicksel
			bgpicksel = irandom(array_length(bgpick)-1)
	}
	image_anglespd = lerp(image_anglespd, ((sin(time*pi)*10) - image_anglee) * 0.96, 0.25)
	image_anglee += image_anglespd
	image_yscalee += cos(time*pi*0.5)*0.04
	
	if string_length(talkstr) > talklen
	{
		if talkcon && (pky_jump2 || mky_jump2 || keyboard_check_pressed(vk_enter))
		{
			scr_soundeffect(choose(sfx_setupMillyTalk1, sfx_setupMillyTalk2, sfx_setupMillyTalk3), random_range(1.35, 1.5))
			talklen = string_length(talkstr)
		}
		else
		{
			talkbuf--
			if talkbuf <= 0
			{
				repeat talkcon ? 1 : 3
				{
					var _c = string_char_at(talkstr, talklen)
					if _c == "!" || _c == "?" || _c == "." || _c == ","
						talkbuf = 10
					else
						talkbuf = 2
					talklen++
				}
				scr_soundeffect(choose(sfx_setupMillyTalk1, sfx_setupMillyTalk2, sfx_setupMillyTalk3), random_range(1.35, 1.5))
			}
		}
	}
	else if talkcon && (pky_jump2 || mky_jump2 || keyboard_check_pressed(vk_enter))
	{
		talknext++
		event_user(1)
	}
}
image_yscalee -= abs(vsp/128)
image_yscalee = lerp(image_yscalee, 1, 0.5)