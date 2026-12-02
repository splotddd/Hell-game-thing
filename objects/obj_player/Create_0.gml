/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 1B5721F8
/// @DnDArgument : "expr" "false"
/// @DnDArgument : "var" "is_walking"
is_walking = false;

/// @DnDAction : YoYo Games.Common.Function_Call
/// @DnDVersion : 1
/// @DnDHash : 52D74762
/// @DnDArgument : "var" "wall_tilemap"
/// @DnDArgument : "function" "layer_tilemap_get_id"
/// @DnDArgument : "arg" ""Tile_Walls""
wall_tilemap = layer_tilemap_get_id("Tile_Walls");

/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 1CDE676F
/// @DnDArgument : "code" "warp_map = layer_tilemap_get_id("Doorways");$(13_10)"
warp_map = layer_tilemap_get_id("Doorways");