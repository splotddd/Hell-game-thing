/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 169F7589
/// @DnDArgument : "var" "fade_alpha"
/// @DnDArgument : "op" "2"
if(fade_alpha > 0){	/// @DnDAction : YoYo Games.Drawing.Set_Color
	/// @DnDVersion : 1
	/// @DnDHash : 665FB9CA
	/// @DnDParent : 169F7589
	/// @DnDArgument : "color" "$FF000000"
	draw_set_colour($FF000000 & $ffffff);
	var l665FB9CA_0=($FF000000 >> 24);
	draw_set_alpha(l665FB9CA_0 / $ff);

	/// @DnDAction : YoYo Games.Drawing.Set_Alpha
	/// @DnDVersion : 1
	/// @DnDHash : 7DAF0226
	/// @DnDParent : 169F7589
	/// @DnDArgument : "alpha" "fade_alpha"
	draw_set_alpha(fade_alpha);

	/// @DnDAction : YoYo Games.Drawing.Draw_Rectangle
	/// @DnDVersion : 1
	/// @DnDHash : 1F2E0559
	/// @DnDParent : 169F7589
	/// @DnDArgument : "x2" "display_get_gui_width()"
	/// @DnDArgument : "y2" "display_get_gui_height()"
	/// @DnDArgument : "fill" "1"
	draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), 0);

	/// @DnDAction : YoYo Games.Drawing.Set_Alpha
	/// @DnDVersion : 1
	/// @DnDHash : 383C9C63
	/// @DnDParent : 169F7589
	draw_set_alpha(1);}