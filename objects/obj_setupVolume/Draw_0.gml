draw_set_halign(0)
draw_set_valign(0)
draw_set_font(global.bigfont)
draw_set_alpha(image_alpha)
for (var i = 0; i < array_length(name); i++)
{
	draw_set_colour(sel == i ? c_white : c_grey)
	draw_text(x, y - 8 + (64 * i), name[i])
	if i <= 2
	{
		draw_sprite(spr_slider, 0, x + 192, y + (64 * i))
		draw_sprite(spr_slidericon, moving[i], (x + 192) + (200 * variable_global_get(val[i])), y + (64 * i) + 12)
	}
}
draw_set_colour(c_white)
draw_set_alpha(1)