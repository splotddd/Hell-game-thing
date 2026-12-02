/// @DnDAction : YoYo Games.Common.Function_Call
/// @DnDVersion : 1
/// @DnDHash : 74289CC2
/// @DnDArgument : "var" "wall_tilemap"
/// @DnDArgument : "function" "layer_tilemap_get_id"
/// @DnDArgument : "arg" ""Tile_Walls""
wall_tilemap = layer_tilemap_get_id("Tile_Walls");

/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 02918CF9
/// @DnDArgument : "code" "warp_map = layer_tilemap_get_id("Doorways");$(13_10)"
warp_map = layer_tilemap_get_id("Doorways");

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 4E00FA0A
/// @DnDArgument : "var" "global.target_x"
/// @DnDArgument : "not" "1"
/// @DnDArgument : "value" "-1"
if(!(global.target_x == -1)){	/// @DnDAction : YoYo Games.Movement.Jump_To_Point
	/// @DnDVersion : 1
	/// @DnDHash : 716A1D07
	/// @DnDParent : 4E00FA0A
	/// @DnDArgument : "x" "global.target_x"
	/// @DnDArgument : "y" "global.target_y"
	x = global.target_x;y = global.target_y;

	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 0C62217C
	/// @DnDParent : 4E00FA0A
	/// @DnDArgument : "value" "-1"
	/// @DnDArgument : "var" "target_x"
	global.target_x = -1;

	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 0FB79663
	/// @DnDParent : 4E00FA0A
	/// @DnDArgument : "value" "-1"
	/// @DnDArgument : "var" "target_y"
	global.target_y = -1;}