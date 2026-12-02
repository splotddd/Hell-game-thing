/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 56CF3CA4
draw_set_colour($FFFFFFFF & $ffffff);
var l56CF3CA4_0=($FFFFFFFF >> 24);
draw_set_alpha(l56CF3CA4_0 / $ff);

/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
/// @DnDVersion : 1
/// @DnDHash : 21EBFB51
/// @DnDArgument : "x1" "120"
/// @DnDArgument : "y1" "120"
/// @DnDArgument : "x2" "520"
/// @DnDArgument : "y2" "300"
draw_rectangle(120, 120, 520, 300, 1);

/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
/// @DnDVersion : 1
/// @DnDHash : 665B0EB5
/// @DnDArgument : "x1" "121"
/// @DnDArgument : "y1" "121"
/// @DnDArgument : "x2" "519"
/// @DnDArgument : "y2" "299"
draw_rectangle(121, 121, 519, 299, 1);

/// @DnDAction : YoYo Games.Drawing.Set_Font
/// @DnDVersion : 1
/// @DnDHash : 7D4EC92C
/// @DnDArgument : "font" "Plurperfection"
/// @DnDSaveInfo : "font" "Plurperfection"
draw_set_font(Plurperfection);

/// @DnDAction : YoYo Games.Drawing.Set_Alignment
/// @DnDVersion : 1.1
/// @DnDHash : 21BEFF7E
draw_set_halign(fa_left);
draw_set_valign(fa_top);

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 4DDDDC37
/// @DnDArgument : "var" "has_save"
/// @DnDArgument : "value" "true"
if(has_save == true){	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 1D8E0D11
	/// @DnDParent : 4DDDDC37
	/// @DnDArgument : "x" "145"
	/// @DnDArgument : "y" "140"
	/// @DnDArgument : "caption" """"
	/// @DnDArgument : "var" "loaded_name"
	draw_text(145, 140, string("") + string(loaded_name));

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 5B199B72
	/// @DnDParent : 4DDDDC37
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "140"
	/// @DnDArgument : "caption" ""LV ""
	/// @DnDArgument : "var" "loaded_lv"
	draw_text(320, 140, string("LV ") + string(loaded_lv));

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 21E1B006
	/// @DnDParent : 4DDDDC37
	/// @DnDArgument : "var" "menu_choice"
	if(menu_choice == 0){	/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 7DE12C09
		/// @DnDParent : 21E1B006
		/// @DnDArgument : "color" "$FF00FFFF"
		draw_set_colour($FF00FFFF & $ffffff);
		var l7DE12C09_0=($FF00FFFF >> 24);
		draw_set_alpha(l7DE12C09_0 / $ff);}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 0355BED1
	/// @DnDParent : 4DDDDC37
	else{	/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 12F27B53
		/// @DnDParent : 0355BED1
		draw_set_colour($FFFFFFFF & $ffffff);
		var l12F27B53_0=($FFFFFFFF >> 24);
		draw_set_alpha(l12F27B53_0 / $ff);
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value
		/// @DnDVersion : 1
		/// @DnDHash : 08045A67
		/// @DnDParent : 0355BED1
		/// @DnDArgument : "x" "350"
		/// @DnDArgument : "y" "245"
		/// @DnDArgument : "caption" "Continue"
		draw_text(350, 245, string(Continue) + "");}}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 056E6868
else{	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 35FAE09B
	/// @DnDParent : 056E6868
	draw_set_colour($FFFFFFFF & $ffffff);
	var l35FAE09B_0=($FFFFFFFF >> 24);
	draw_set_alpha(l35FAE09B_0 / $ff);

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 1AC131A3
	/// @DnDParent : 056E6868
	/// @DnDArgument : "x" "145"
	/// @DnDArgument : "y" "140"
	/// @DnDArgument : "caption" ""---""
	draw_text(145, 140, string("---") + "");

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 1F1C599C
	/// @DnDParent : 056E6868
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "140"
	/// @DnDArgument : "caption" ""LV 0""
	draw_text(320, 140, string("LV 0") + "");

	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 1F3C30E6
	/// @DnDParent : 056E6868
	/// @DnDArgument : "color" "$FF00FFFF"
	draw_set_colour($FF00FFFF & $ffffff);
	var l1F3C30E6_0=($FF00FFFF >> 24);
	draw_set_alpha(l1F3C30E6_0 / $ff);

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 2F5ABC45
	/// @DnDParent : 056E6868
	/// @DnDArgument : "x" "265"
	/// @DnDArgument : "y" "245"
	/// @DnDArgument : "caption" ""Begin Game""
	draw_text(265, 245, string("Begin Game") + "");}