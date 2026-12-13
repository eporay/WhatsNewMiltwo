obj_player.palIndex = 1;
if file_exists(game_save_id+"setupdone.txt")
	room_goto(Mainmenu)
else
{
	show_message("pawkone please dont fucking execute me for porting milly im sorry i need to port all the fucking commits to ts")
	instance_create(0,0,obj_setup)	
}
global.connected = false;
