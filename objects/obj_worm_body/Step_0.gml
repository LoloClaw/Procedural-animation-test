vsp += grv;
if (place_meeting(x, y + vsp, obj_block)) vsp = 0;
y += vsp;

var prev_part = parts_list[current_part - 1];
prev_dir = point_direction(x, y, prev_part.x, prev_part.y) + 180;

if (point_distance(x, y, prev_part.x, prev_part.y) > distance)
{
	x = prev_part.x + lengthdir_x(distance, prev_dir);
	y = prev_part.y + lengthdir_y(distance, prev_dir);
}

if (y == yprevious) vsp = 0;