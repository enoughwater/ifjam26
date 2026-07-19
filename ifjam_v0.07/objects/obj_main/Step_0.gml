ysp += 0.1
xsp = 0

if keyboard_check(vk_left) || keyboard_check(ord("A"))
{
	xsp = -vel
	image_xscale = -1;
}
if (keyboard_check(vk_right) || keyboard_check(ord("D")))
{
	xsp = vel;
	image_xscale = 1;
}
if place_meeting(x, y+1, obj_chao)
{
        ysp = 0
        if keyboard_check(vk_up) || keyboard_check(vk_space) || keyboard_check(ord("W"))
        {
                ysp = -2
        }
}
move_and_collide(xsp, ysp, obj_chao)

if (keyboard_check_pressed(ord("R"))) //reseta a sala
{
    room_restart();
}