// Draw the health fill behind the existing frame.
var _battle = instance_find(obj_player_battle, 0);
var _health_ratio = 0;

if (_battle != noone && _battle.player_max_hp > 0) {
    _health_ratio = clamp(_battle.player_hp / _battle.player_max_hp, 0, 1);
}

var _bar_left = x - sprite_get_width(sprite_index) * 0.5 + 5;
var _bar_top = y - sprite_get_height(sprite_index) * 0.5 + 5;
var _bar_width = (sprite_get_width(sprite_index) - 10) * _health_ratio;
var _bar_bottom = y + sprite_get_height(sprite_index) * 0.5 - 5;

draw_set_color(make_color_rgb(12, 241, 255));
draw_rectangle(_bar_left, _bar_top, _bar_left + _bar_width, _bar_bottom, false);
draw_set_color(c_white);
draw_self();
