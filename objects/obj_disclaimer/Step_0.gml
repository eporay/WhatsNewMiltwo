with obj_player
{
	state = -4
	hsp = 0
	vsp = 0
	x = -200
	y = -200
}

if active && (global.mky_jump2 || global.pky_jump2)
	active = false
if !active //dont wait for next frame people are waiting
{
	if file_exists(game_save_id+$"setupdone.txt")
	{
		with obj_player
			targetRoom = Mainmenu
		if scr_fadeout()
			instance_destroy()
	}
	else
	{
		instance_create(0,0,obj_setup)
		instance_destroy()
	}
}