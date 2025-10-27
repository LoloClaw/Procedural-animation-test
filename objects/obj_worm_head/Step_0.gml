var h_move = -keyboard_check(vk_left) + keyboard_check(vk_right);
var v_move = -keyboard_check(vk_up) + keyboard_check(vk_down);
var jump = keyboard_check_pressed(vk_space)

if (place_meeting(x + 2, y, obj_block)) or (place_meeting(x - 2, y, obj_block))
{
	vsp = v_move * spd / 2;
	if (jump)
	{
		vsp = -2.5;
		if (place_meeting(x + 2, y, obj_block)) push = -2;
		else push = 2;
	}
}
else 
{
	if (!place_meeting(x, y -2, obj_block)) vsp += grv;
	else if (v_move > 0) y += 2;
}

if (push == 0) hsp = h_move * spd;
else hsp = 0;

if (place_meeting(x, y + vsp, obj_block)) vsp = 0;
if (place_meeting(x, y + 1, obj_block)) and (jump) vsp = -3;
if (place_meeting(x + hsp + push, y, obj_block)) 
{
	hsp = 0;
	push = 0;
}

if (push > 0) push = max(0, push - 0.1);
if (push < 0) push = min(0, push + 0.1);
y += vsp;
x += hsp + push;