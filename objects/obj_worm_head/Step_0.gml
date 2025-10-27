var h_move = -keyboard_check(vk_left) + keyboard_check(vk_right);
var v_move = -keyboard_check(vk_up) + keyboard_check(vk_down);
if (keyboard_check_pressed(vk_space)) and (place_meeting(x, y + 1, obj_block)) vsp = -5;

hsp = h_move * spd;
vsp += grv;

if (place_meeting(x, y + vsp, obj_block)) vsp = 0;
if (place_meeting(x + hsp, y, obj_block)) hsp = 0;

y += vsp;
x += hsp;