shake = 8;
shkea = 8;
fall = false;
depth = -9999;
alarm[0] = 5;
x = clamp(x, 200, 760);
y = clamp(y, 200, 340);
vsp = 0;
if global.escapeLap = 3
{
	sprite_index = spr_hipnatuese_dead_lap
}