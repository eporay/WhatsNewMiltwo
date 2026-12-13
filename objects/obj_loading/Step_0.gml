var _l = array_length(load)
if loadpart >= _l
{
	instance_destroy()
	event_user(0)
	exit
}
loadprg = loadpart

var _q = load[loadpart][0], _r = load[loadpart][1]
if is_array(_q)
{
	var _al = array_length(_q)
	if _r < 0
		load[loadpart][1] = _al
	else
	{	
		if _al <= 0
			loadpart++
		else
			texture_prefetch(array_shift(_q))
		loadprg = loadpart + 1 - (_al / max(1, _r))
	}
}
else
{
	if !_r
	{
		audio_group_load(_q)
		load[loadpart][1] = true
	}
	else
	{
		loadprg = loadpart + (audio_group_load_progress(_q) * 0.01)
		if loadprg >= loadpart + 1
			loadpart++
	}
}
loadprg /= _l