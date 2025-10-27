var h_move = -keyboard_check(vk_left) + keyboard_check(vk_right);
var v_move = -keyboard_check(vk_up) + keyboard_check(vk_down);

x += h_move * spd;
y += v_move * spd;