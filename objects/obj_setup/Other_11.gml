talklen = 0
talkbuf = 0
talkstr = talkstrs[talknext][0]
image_index = talkstrs[talknext][1]
if is_callable(talkstrs[talknext][2])
	talkstrs[talknext][2]()
talkcon = talkstrs[talknext][3]
scr_soundeffect(sfx_setupMillyNext, random_range(0.85,1.15))