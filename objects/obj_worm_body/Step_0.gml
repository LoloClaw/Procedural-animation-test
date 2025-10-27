if (!place_meeting(x + 2, y, obj_block)) and (!place_meeting(x - 2, y, obj_block)) and (!place_meeting(x, y -2, obj_block)) vsp += grv;
if (place_meeting(x, y + vsp, obj_block)) vsp = 0;
if (!place_meeting(x + 2, y, obj_block)) and (!place_meeting(x - 2, y, obj_block)) y += vsp;

var prev_part = parts_list[current_part - 1];
prev_dir = point_direction(x, y, prev_part.x, prev_part.y) + 180;

if (point_distance(x, y, prev_part.x, prev_part.y) > distance)
{
	var amount = 1;
	do
	{
		x = prev_part.x + lengthdir_x(distance, prev_dir);
		y = prev_part.y + lengthdir_y(distance, prev_dir);
		amount = -amount;
		amount += sign(amount);
		prev_dir += amount;
	}
	until (!place_meeting(x, y, obj_block))
}

with(parts_list[0]) if (place_meeting(x, y - 2, obj_block)) and (hsp != 0) with (other) if (!place_meeting(x, y - 2, obj_block))
{
	y --;
	vsp = 0;
}

if (y == yprevious) vsp = 0;