/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 208C6A42
/// @DnDArgument : "code" "// Check if this button is currently selected (change 0 to 1 for Magic, 2 for Item)$(13_10)if (obj_player_battle.menu_index == 2) {$(13_10)    // Draw the outline using this instance scale$(13_10)    gpu_set_fog(true, c_yellow, 0, 0); // Change c_yellow to c_white if you prefer white!$(13_10)    draw_sprite_ext(sprite_index, image_index, x - image_xscale, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);$(13_10)    draw_sprite_ext(sprite_index, image_index, x + image_xscale, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);$(13_10)    draw_sprite_ext(sprite_index, image_index, x, y - image_yscale, image_xscale, image_yscale, image_angle, c_white, image_alpha);$(13_10)    draw_sprite_ext(sprite_index, image_index, x, y + image_yscale, image_xscale, image_yscale, image_angle, c_white, image_alpha);$(13_10)    gpu_set_fog(false, c_white, 0, 0);$(13_10)}$(13_10)$(13_10)// Draw the normal sprite on top$(13_10)draw_self();$(13_10)"
// Check if this button is currently selected (change 0 to 1 for Magic, 2 for Item)
if (obj_player_battle.menu_index == 2) {
    // Draw the outline using this instance scale
    gpu_set_fog(true, c_yellow, 0, 0); // Change c_yellow to c_white if you prefer white!
    draw_sprite_ext(sprite_index, image_index, x - image_xscale, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    draw_sprite_ext(sprite_index, image_index, x + image_xscale, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    draw_sprite_ext(sprite_index, image_index, x, y - image_yscale, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    draw_sprite_ext(sprite_index, image_index, x, y + image_yscale, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    gpu_set_fog(false, c_white, 0, 0);
}

// Draw the normal sprite on top
draw_self();