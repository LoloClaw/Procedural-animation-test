var h_move = -keyboard_check(vk_left) + keyboard_check(vk_right);
var v_move = -keyboard_check(vk_up) + keyboard_check(vk_down);

hsp = h_move * spd;

if (place_meeting(x + 2, y, obj_block)) or (place_meeting(x - 2, y, obj_block))
{
	vsp = v_move * spd / 2;
}
else vsp += grv;

if (place_meeting(x, y + vsp, obj_block)) vsp = 0;
if (place_meeting(x + hsp, y, obj_block)) hsp = 0;

y += vsp;
x += hsp;