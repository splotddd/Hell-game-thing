/// @DnDAction : YoYo Games.Drawing.Set_Font
/// @DnDVersion : 1
/// @DnDHash : 0293AB5D
/// @DnDArgument : "font" "Plurperfection"
/// @DnDSaveInfo : "font" "Plurperfection"
draw_set_font(Plurperfection);

/// @DnDAction : YoYo Games.Drawing.Set_Alignment
/// @DnDVersion : 1.1
/// @DnDHash : 1FCB4C6A
/// @DnDArgument : "halign" "fa_center"
/// @DnDArgument : "valign" "fa_middle"
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 52A19C64
/// @DnDArgument : "var" "room"
/// @DnDArgument : "value" "Main_Menu"
if (room == Main_Menu)
{
	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 3CA282C1
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "color" "$FF00FFFF"
	draw_set_colour($FF00FFFF & $ffffff);
	var l3CA282C1_0 = ($FF00FFFF >> 24);
	draw_set_alpha(l3CA282C1_0 / $ff);

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 2470B30C
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "var" "menu_selection"
	/// @DnDArgument : "value" "0"
	if (menu_selection == 0)
	{
		/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
		/// @DnDVersion : 1
		/// @DnDHash : 18D9A661
		/// @DnDParent : 2470B30C
		/// @DnDArgument : "x1" "208"
		/// @DnDArgument : "y1" "178"
		/// @DnDArgument : "x2" "432"
		/// @DnDArgument : "y2" "226"
		/// @DnDArgument : "fill" "0"
		draw_rectangle(208, 178, 432, 226, 1);
	}

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 7E4372D2
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "var" "menu_selection"
	/// @DnDArgument : "value" "1"
	if (menu_selection == 1)
	{
		/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
		/// @DnDVersion : 1
		/// @DnDHash : 6EA6B54C
		/// @DnDParent : 7E4372D2
		/// @DnDArgument : "x1" "208"
		/// @DnDArgument : "y1" "242"
		/// @DnDArgument : "x2" "432"
		/// @DnDArgument : "y2" "290"
		/// @DnDArgument : "fill" "0"
		draw_rectangle(208, 242, 432, 290, 1);
	}

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 12214AD9
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "var" "menu_selection"
	/// @DnDArgument : "value" "2"
	if (menu_selection == 2)
	{
		/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
		/// @DnDVersion : 1
		/// @DnDHash : 37A76BC5
		/// @DnDParent : 12214AD9
		/// @DnDArgument : "x1" "208"
		/// @DnDArgument : "y1" "306"
		/// @DnDArgument : "x2" "432"
		/// @DnDArgument : "y2" "354"
		/// @DnDArgument : "fill" "0"
		draw_rectangle(208, 306, 432, 354, 1);
	}

	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 005EA753
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "color" "$FF404040"
	draw_set_colour($FF404040 & $ffffff);
	var l005EA753_0 = ($FF404040 >> 24);
	draw_set_alpha(l005EA753_0 / $ff);

	/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
	/// @DnDVersion : 1
	/// @DnDHash : 91C1402B
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "x1" "210"
	/// @DnDArgument : "y1" "180"
	/// @DnDArgument : "x2" "430"
	/// @DnDArgument : "y2" "224"
	/// @DnDArgument : "fill" "1"
	draw_rectangle(210, 180, 430, 224, 0);

	/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
	/// @DnDVersion : 1
	/// @DnDHash : 6E772D04
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "x1" "210"
	/// @DnDArgument : "y1" "244"
	/// @DnDArgument : "x2" "430"
	/// @DnDArgument : "y2" "288"
	/// @DnDArgument : "fill" "1"
	draw_rectangle(210, 244, 430, 288, 0);

	/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
	/// @DnDVersion : 1
	/// @DnDHash : D46A9BF8
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "x1" "210"
	/// @DnDArgument : "y1" "308"
	/// @DnDArgument : "x2" "430"
	/// @DnDArgument : "y2" "352"
	/// @DnDArgument : "fill" "1"
	draw_rectangle(210, 308, 430, 352, 0);

	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 4287899A
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "color" "$FFFFFFFF"
	draw_set_colour($FFFFFFFF & $ffffff);
	var l4287899A_0 = ($FFFFFFFF >> 24);
	draw_set_alpha(l4287899A_0 / $ff);

	/// @DnDAction : YoYo Games.Drawing.Draw_Sprite
	/// @DnDVersion : 1
	/// @DnDHash : 2B93803E
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "x" "192"
	/// @DnDArgument : "y" "100.5"
	/// @DnDArgument : "sprite" "Hellbound_title"
	/// @DnDSaveInfo : "sprite" "Hellbound_title"
	draw_sprite(Hellbound_title, 0, 192, 100.5);

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : B291F437
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "202"
	/// @DnDArgument : "caption" ""PLAY""
	draw_text(320, 202, string("PLAY") + "");

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 92203CA6
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "266"
	/// @DnDArgument : "caption" ""SETTINGS""
	draw_text(320, 266, string("SETTINGS") + "");

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 350D516E
	/// @DnDParent : 52A19C64
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "330"
	/// @DnDArgument : "caption" ""CREDITS""
	draw_text(320, 330, string("CREDITS") + "");
}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 2053ABCE
/// @DnDArgument : "var" "room"
/// @DnDArgument : "value" "Settings"
if (room == Settings)
{
	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 568DAEC6
	/// @DnDParent : 2053ABCE
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "150"
	/// @DnDArgument : "caption" ""SETTINGS""
	draw_text(320, 150, string("SETTINGS") + "");

	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 6617DB34
	/// @DnDParent : 2053ABCE
	/// @DnDArgument : "color" "$FF404040"
	draw_set_colour($FF404040 & $ffffff);
	var l6617DB34_0 = ($FF404040 >> 24);
	draw_set_alpha(l6617DB34_0 / $ff);

	/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
	/// @DnDVersion : 1
	/// @DnDHash : 6FCDE70A
	/// @DnDParent : 2053ABCE
	/// @DnDArgument : "x1" "210"
	/// @DnDArgument : "y1" "232"
	/// @DnDArgument : "x2" "430"
	/// @DnDArgument : "y2" "280"
	/// @DnDArgument : "fill" "1"
	draw_rectangle(210, 232, 430, 280, 0);

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 3931AB43
	/// @DnDParent : 2053ABCE
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "256"
	/// @DnDArgument : "caption" ""Z TO RETURN""
	draw_text(320, 256, string("Z TO RETURN") + "");
}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 8D10E3C4
/// @DnDArgument : "var" "room"
/// @DnDArgument : "value" "Credits"
if (room == Credits)
{
	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 1AA1D086
	/// @DnDParent : 8D10E3C4
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "150"
	/// @DnDArgument : "caption" ""CREDITS""
	draw_text(320, 150, string("CREDITS") + "");

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 33EAC42E
	/// @DnDParent : 8D10E3C4
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "220"
	/// @DnDArgument : "caption" ""MADE WITH GAMEMAKER""
	draw_text(320, 220, string("MADE WITH GAMEMAKER") + "");

	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 3A7A543A
	/// @DnDParent : 8D10E3C4
	/// @DnDArgument : "color" "$FF404040"
	draw_set_colour($FF404040 & $ffffff);
	var l3A7A543A_0 = ($FF404040 >> 24);
	draw_set_alpha(l3A7A543A_0 / $ff);

	/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
	/// @DnDVersion : 1
	/// @DnDHash : 0C174D0E
	/// @DnDParent : 8D10E3C4
	/// @DnDArgument : "x1" "210"
	/// @DnDArgument : "y1" "282"
	/// @DnDArgument : "x2" "430"
	/// @DnDArgument : "y2" "330"
	/// @DnDArgument : "fill" "1"
	draw_rectangle(210, 282, 430, 330, 0);

	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 2083A15B
	/// @DnDParent : 8D10E3C4
	/// @DnDArgument : "color" "$FFFFFFFF"
	draw_set_colour($FFFFFFFF & $ffffff);
	var l2083A15B_0 = ($FFFFFFFF >> 24);
	draw_set_alpha(l2083A15B_0 / $ff);

	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : A6D5C039
	/// @DnDParent : 8D10E3C4
	/// @DnDArgument : "x" "320"
	/// @DnDArgument : "y" "306"
	/// @DnDArgument : "caption" ""Z TO RETURN""
	draw_text(320, 306, string("Z TO RETURN") + "");
}

/// @DnDAction : YoYo Games.Drawing.Set_Alignment
/// @DnDVersion : 1.1
/// @DnDHash : 2D7B3E6A
/// @DnDArgument : "halign" "fa_left"
/// @DnDArgument : "valign" "fa_top"
draw_set_halign(fa_left);
draw_set_valign(fa_top);
