/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 2FB6EDC7
/// @DnDArgument : "color" "$FF99907A"
draw_set_colour($FF99907A & $ffffff);
var l2FB6EDC7_0=($FF99907A >> 24);
draw_set_alpha(l2FB6EDC7_0 / $ff);

/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
/// @DnDVersion : 1
/// @DnDHash : 5FF901DF
/// @DnDArgument : "x1" "40"
/// @DnDArgument : "y1" "display_get_gui_height() - 180"
/// @DnDArgument : "x2" "display_get_gui_width() - 40"
/// @DnDArgument : "y2" "display_get_gui_height() - 20"
/// @DnDArgument : "fill" "1"
draw_rectangle(40, display_get_gui_height() - 180, display_get_gui_width() - 40, display_get_gui_height() - 20, 0);

/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 41EC74AC
/// @DnDArgument : "color" "$FFE5D8B6"
draw_set_colour($FFE5D8B6 & $ffffff);
var l41EC74AC_0=($FFE5D8B6 >> 24);
draw_set_alpha(l41EC74AC_0 / $ff);

/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
/// @DnDVersion : 1
/// @DnDHash : 1CB4F205
/// @DnDArgument : "x1" "44"
/// @DnDArgument : "y1" "display_get_gui_height() - 176"
/// @DnDArgument : "x2" "display_get_gui_width() - 44"
/// @DnDArgument : "y2" "display_get_gui_height() - 24"
/// @DnDArgument : "fill" "1"
draw_rectangle(44, display_get_gui_height() - 176, display_get_gui_width() - 44, display_get_gui_height() - 24, 0);

/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 58655B39
/// @DnDArgument : "color" "$FFD8E5CE"
draw_set_colour($FFD8E5CE & $ffffff);
var l58655B39_0=($FFD8E5CE >> 24);
draw_set_alpha(l58655B39_0 / $ff);

/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
/// @DnDVersion : 1
/// @DnDHash : 639C7437
/// @DnDArgument : "x1" "48"
/// @DnDArgument : "y1" "display_get_gui_height() - 172"
/// @DnDArgument : "x2" "display_get_gui_width() - 48"
/// @DnDArgument : "y2" "display_get_gui_height() - 28"
/// @DnDArgument : "fill" "1"
draw_rectangle(48, display_get_gui_height() - 172, display_get_gui_width() - 48, display_get_gui_height() - 28, 0);

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 1FAFD6A1
/// @DnDArgument : "var" "portrait"
/// @DnDArgument : "not" "1"
/// @DnDArgument : "value" "noone"
if(!(portrait == noone)){	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 4C014EE6
	/// @DnDParent : 1FAFD6A1
	/// @DnDArgument : "color" "$FF665A3D"
	draw_set_colour($FF665A3D & $ffffff);
	var l4C014EE6_0=($FF665A3D >> 24);
	draw_set_alpha(l4C014EE6_0 / $ff);

	/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
	/// @DnDVersion : 1
	/// @DnDHash : 17C314E0
	/// @DnDParent : 1FAFD6A1
	/// @DnDArgument : "x1" "display_get_gui_width() - 176"
	/// @DnDArgument : "y1" "display_get_gui_height() - 166"
	/// @DnDArgument : "x2" "display_get_gui_width() - 64"
	/// @DnDArgument : "y2" "display_get_gui_height() - 60"
	/// @DnDArgument : "fill" "1"
	draw_rectangle(display_get_gui_width() - 176, display_get_gui_height() - 166, display_get_gui_width() - 64, display_get_gui_height() - 60, 0);

	/// @DnDAction : YoYo Games.Drawing.Draw_Sprite
	/// @DnDVersion : 1
	/// @DnDHash : 68858465
	/// @DnDParent : 1FAFD6A1
	/// @DnDArgument : "x" "display_get_gui_width() - 120"
	/// @DnDArgument : "y" "display_get_gui_height() - 109"
	/// @DnDArgument : "sprite" "portrait"
	draw_sprite(portrait, 0, display_get_gui_width() - 120, display_get_gui_height() - 109);}

/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 4981BE6F
/// @DnDArgument : "color" "$FF000000"
draw_set_colour($FF000000 & $ffffff);
var l4981BE6F_0=($FF000000 >> 24);
draw_set_alpha(l4981BE6F_0 / $ff);

/// @DnDAction : YoYo Games.Drawing.Set_Font
/// @DnDVersion : 1
/// @DnDHash : 626AA079
/// @DnDArgument : "font" "Plurperfection"
/// @DnDSaveInfo : "font" "Plurperfection"
draw_set_font(Plurperfection);

/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 45D2BA8E
/// @DnDArgument : "code" "var _frame_center_x = display_get_gui_width() - 120; // Center of your 120px portrait frame$(13_10)var _name_y = display_get_gui_height() - 52;$(13_10)var _max_name_width = 112; // Fits cleanly inside the 120px frame with padding$(13_10)$(13_10)// Measure how wide the name is at full size, and scale down only if it's too wide$(13_10)var _raw_width = string_width(npc_name);$(13_10)var _scale = min(1, _max_name_width / max(1, _raw_width));$(13_10)$(13_10)// Center the name horizontally under the portrait$(13_10)draw_set_halign(fa_center);$(13_10)draw_text_transformed(_frame_center_x, _name_y, npc_name, _scale, _scale, 0);$(13_10)draw_set_halign(fa_left); // Reset alignment so your main dialogue text stays left-aligned!$(13_10)"
var _frame_center_x = display_get_gui_width() - 120; // Center of your 120px portrait frame
var _name_y = display_get_gui_height() - 52;
var _max_name_width = 112; // Fits cleanly inside the 120px frame with padding

// Measure how wide the name is at full size, and scale down only if it's too wide
var _raw_width = string_width(npc_name);
var _scale = min(1, _max_name_width / max(1, _raw_width));

// Center the name horizontally under the portrait
draw_set_halign(fa_center);
draw_text_transformed(_frame_center_x, _name_y, npc_name, _scale, _scale, 0);
draw_set_halign(fa_left); // Reset alignment so your main dialogue text stays left-aligned!

/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 7C81C881
/// @DnDArgument : "color" "$FF000000"
draw_set_colour($FF000000 & $ffffff);
var l7C81C881_0=($FF000000 >> 24);
draw_set_alpha(l7C81C881_0 / $ff);

/// @DnDAction : YoYo Games.Drawing.Set_Font
/// @DnDVersion : 1
/// @DnDHash : 7251E6D1
/// @DnDArgument : "font" "Plurperfection"
/// @DnDSaveInfo : "font" "Plurperfection"
draw_set_font(Plurperfection);

/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 200A06F4
/// @DnDArgument : "code" "var _visible_text = string_copy(current_text, 1, floor(char_count));$(13_10)var _line_height = 28; // Vertical space between wrapped lines (increase if lines touch)$(13_10)var _max_width = display_get_gui_width() - 136; // Keeps text inside the right border$(13_10)$(13_10)// Leave extra room on the right if a character portrait is visible$(13_10)if (portrait != noone) {$(13_10)    _max_width = display_get_gui_width() - 260;$(13_10)}$(13_10)$(13_10)draw_text_ext(68, display_get_gui_height() - 154, _visible_text, _line_height, _max_width);$(13_10)"
var _visible_text = string_copy(current_text, 1, floor(char_count));
var _line_height = 28; // Vertical space between wrapped lines (increase if lines touch)
var _max_width = display_get_gui_width() - 136; // Keeps text inside the right border

// Leave extra room on the right if a character portrait is visible
if (portrait != noone) {
    _max_width = display_get_gui_width() - 260;
}

draw_text_ext(68, display_get_gui_height() - 154, _visible_text, _line_height, _max_width);

/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 4B5C931A
/// @DnDArgument : "code" "if (dialogue_mode == \"CHOICE\") {$(13_10)    draw_set_font(Plurperfection);$(13_10)    draw_set_colour(c_black);$(13_10)    draw_set_halign(fa_left);$(13_10)    var _option_x = 68;$(13_10)    var _option_y = display_get_gui_height() - 82;$(13_10)    for (var _i = 0; _i < array_length(dialogue_words); _i++) {$(13_10)        var _word = dialogue_words[_i];$(13_10)        draw_text(_option_x, _option_y, _word);$(13_10)        var _word_width = string_width(_word);$(13_10)        if (_i == dialogue_choice) draw_line(_option_x, _option_y + 23, _option_x + _word_width, _option_y + 23);$(13_10)        _option_x += _word_width + 36;$(13_10)    }$(13_10)}$(13_10)"
if (dialogue_mode == "CHOICE") {
    draw_set_font(Plurperfection);
    draw_set_colour(c_black);
    draw_set_halign(fa_left);
    var _option_x = 68;
    var _option_y = display_get_gui_height() - 82;
    for (var _i = 0; _i < array_length(dialogue_words); _i++) {
        var _word = dialogue_words[_i];
        draw_text(_option_x, _option_y, _word);
        var _word_width = string_width(_word);
        if (_i == dialogue_choice) draw_line(_option_x, _option_y + 23, _option_x + _word_width, _option_y + 23);
        _option_x += _word_width + 36;
    }
}
