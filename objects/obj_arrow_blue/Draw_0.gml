// Yellow press highlight, matching the battle menu buttons.
if (instance_exists(obj_player_battle)
    && keyboard_check(obj_player_battle.lane_keys[3])
    && (!variable_instance_exists(id, "is_note") || !is_note)) {
    gpu_set_fog(true, c_yellow, 0, 0);
    draw_sprite_ext(sprite_index, image_index, x - image_xscale, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    draw_sprite_ext(sprite_index, image_index, x + image_xscale, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    draw_sprite_ext(sprite_index, image_index, x, y - image_yscale, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    draw_sprite_ext(sprite_index, image_index, x, y + image_yscale, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    gpu_set_fog(false, c_white, 0, 0);
}
draw_self();
