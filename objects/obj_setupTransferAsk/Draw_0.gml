draw_set_halign(0)
draw_set_valign(0)
draw_set_font(global.bigfont)
draw_set_alpha(image_alpha)
for (var i = 0; i < array_length(name); i++)
{
	draw_set_colour(sel == i ? c_white : c_grey)
	draw_text(x, y - 8 + (64 * i), name[i])
}
draw_set_colour(c_white)
draw_set_alpha(1)