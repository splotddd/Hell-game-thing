/// @DnDAction : YoYo Games.Files.If_File_Exists
/// @DnDVersion : 1
/// @DnDHash : 0608F317
/// @DnDArgument : "file" ""save1.ini""
var l0608F317_0 = file_exists("save1.ini");if(l0608F317_0){	/// @DnDAction : YoYo Games.Files.Open_Ini
	/// @DnDVersion : 1
	/// @DnDHash : 5C7E9DFD
	/// @DnDParent : 0608F317
	/// @DnDArgument : "filename" ""save1.ini""
	ini_open("save1.ini");

	/// @DnDAction : YoYo Games.Files.Ini_Read
	/// @DnDVersion : 1
	/// @DnDHash : 2096B5DF
	/// @DnDParent : 0608F317
	/// @DnDArgument : "var" "loaded_name"
	/// @DnDArgument : "section" ""Player""
	/// @DnDArgument : "key" ""Name""
	/// @DnDArgument : "default" ""EMPTY""
	loaded_name = ini_read_string("Player", "Name", "EMPTY");

	/// @DnDAction : YoYo Games.Files.Ini_Read
	/// @DnDVersion : 1
	/// @DnDHash : 7AE4DCD4
	/// @DnDParent : 0608F317
	/// @DnDArgument : "var" "loaded_lv"
	/// @DnDArgument : "type" "1"
	/// @DnDArgument : "section" ""Player""
	/// @DnDArgument : "key" ""LV""
	/// @DnDArgument : "default" ""1""
	loaded_lv = ini_read_real("Player", "LV", "1");

	/// @DnDAction : YoYo Games.Files.Ini_Read
	/// @DnDVersion : 1
	/// @DnDHash : 30DBD261
	/// @DnDParent : 0608F317
	/// @DnDArgument : "var" "loaded_room"
	/// @DnDArgument : "type" "1"
	/// @DnDArgument : "section" ""Player""
	/// @DnDArgument : "key" ""Room""
	/// @DnDArgument : "default" ""Room1""
	loaded_room = ini_read_real("Player", "Room", "Room1");

	/// @DnDAction : YoYo Games.Files.Close_Ini
	/// @DnDVersion : 1
	/// @DnDHash : 339F17FA
	/// @DnDParent : 0608F317
	ini_close();

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 7D4FDA5D
	/// @DnDParent : 0608F317
	/// @DnDArgument : "expr" "true"
	/// @DnDArgument : "var" "has_save"
	has_save = true;}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 1CD6C4CF
else{	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 00EE285F
	/// @DnDParent : 1CD6C4CF
	/// @DnDArgument : "expr" "false"
	/// @DnDArgument : "var" "has_save"
	has_save = false;}

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 47664BE8
/// @DnDArgument : "var" "menu_choice"
menu_choice = 0;