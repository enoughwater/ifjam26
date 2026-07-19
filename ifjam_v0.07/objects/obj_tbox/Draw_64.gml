var largura = display_get_gui_width();
var altura = display_get_gui_height();
var BoxX = (largura - boxWidth) / 2;
var BoxY = altura - boxHeight - 20; 
draw_set_font(fnt);
draw_set_color(c_black);
draw_set_alpha(0.8);
draw_rectangle(BoxX, BoxY, BoxX+ boxWidth, BoxY + boxHeight, false);
draw_set_color(c_white);
draw_set_alpha(1.0);//opacidade volta aop normal
draw_rectangle(BoxX, BoxY, BoxX + boxWidth, BoxY+boxHeight, true);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
var antes = ceil(charCount);
if (charCount < string_length(text[page]))
{
    charCount += 0.5;

    if (ceil(charCount) != antes)
    {
        var letra = string_char_at(text[page], ceil(charCount));

        if (letra != " ")
        {
            audio_play_sound(snd_fala, 1, false);
        }
    }
}
textPart = string_copy(text[page],1,ceil(charCount));
draw_text_ext(BoxX + 16,BoxY + 16, textPart, 42, boxWidth -16);
//esse treco vai funcionar AGORAAA aaaaaaaaaah!