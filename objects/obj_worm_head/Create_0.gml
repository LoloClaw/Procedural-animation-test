image_xscale = 2;
image_yscale = 2;

parts_list = [id];

for (var i = 1; i <= length; i++)
{
	with (instance_create_layer(x - distance * i, y, layer, obj_worm_body))
	{
		other.parts_list[i] = id;
		current_part = i;
		distance = other.distance;
	}
}

obj_worm_body.parts_list = parts_list;

grv = 0.2;
vsp = 0;
hsp = 0;