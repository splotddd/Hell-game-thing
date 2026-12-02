/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 221AC1AA
draw_set_colour($FFFFFFFF & $ffffff);
var l221AC1AA_0=($FFFFFFFF >> 24);
draw_set_alpha(l221AC1AA_0 / $ff);

/// @DnDAction : YoYo Games.Drawing.Set_Alignment
/// @DnDVersion : 1.1
/// @DnDHash : 5A6A3A5D
/// @DnDArgument : "halign" "fa_center"
/// @DnDArgument : "valign" "fa_middle"
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

/// @DnDAction : YoYo Games.Drawing.Set_Font
/// @DnDVersion : 1
/// @DnDHash : 0B0DA374
/// @DnDArgument : "font" "Plurperfection"
/// @DnDSaveInfo : "font" "Plurperfection"
draw_set_font(Plurperfection);

/// @DnDAction : YoYo Games.Drawing.Draw_Value
/// @DnDVersion : 1
/// @DnDHash : 20918BDE
/// @DnDArgument : "x" "320"
/// @DnDArgument : "y" "240"
/// @DnDArgument : "caption" ""LOADING...""
draw_text(320, 240, string("LOADING...") + "");