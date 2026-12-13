moving = array_create(3, 0)
name =
[
	lang_get_phrase("option_audio_master"),
	lang_get_phrase("option_audio_music"),
	lang_get_phrase("option_audio_sfx"),
	lang_get_phrase("option_apply"),
]
val =
[
	"MasterVolume",
	"MusicVolume",
	"SfxVolume",
]
sel = 0
fadespd = 0
fade = 0
image_alpha = 0
x = 24
y = 200
depth = -1000

screamSnd = FMODcreate_event("event:/Sfx/UI/Pause/slider")
fmod_studio_event_instance_start(screamSnd)
fmod_studio_event_instance_set_paused(screamSnd, true)