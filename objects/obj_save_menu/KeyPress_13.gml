/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 2632595B
/// @DnDArgument : "var" "has_save"
/// @DnDArgument : "value" "true"
if(has_save == true){	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 01A0DCDE
	/// @DnDParent : 2632595B
	/// @DnDArgument : "var" "menu_choice"
	if(menu_choice == 0){	/// @DnDAction : YoYo Games.Common.Set_Global
		/// @DnDVersion : 1
		/// @DnDHash : 72BFBD8C
		/// @DnDParent : 01A0DCDE
		/// @DnDArgument : "value" "loaded_name"
		/// @DnDArgument : "var" "playername"
		global.playername = loaded_name;
	
		/// @DnDAction : YoYo Games.Common.Set_Global
		/// @DnDVersion : 1
		/// @DnDHash : 524AB08F
		/// @DnDParent : 01A0DCDE
		/// @DnDArgument : "value" "loaded_lv"
		/// @DnDArgument : "var" "player_lv"
		global.player_lv = loaded_lv;
	
		/// @DnDAction : YoYo Games.Rooms.Go_To_Room
		/// @DnDVersion : 1
		/// @DnDHash : 0F73FBCD
		/// @DnDParent : 01A0DCDE
		/// @DnDArgument : "room" "Room1"
		/// @DnDSaveInfo : "room" "Room1"
		room_goto(Room1);}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 1759C291
	/// @DnDParent : 2632595B
	else{	/// @DnDAction : YoYo Games.Files.File_Delete
		/// @DnDVersion : 1
		/// @DnDHash : 6677D5F2
		/// @DnDParent : 1759C291
		/// @DnDArgument : "file" ""save1.txt""
		file_delete("save1.txt");
	
		/// @DnDAction : YoYo Games.Rooms.Restart_Room
		/// @DnDVersion : 1
		/// @DnDHash : 4217B69C
		/// @DnDParent : 1759C291
		room_restart();}}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 77FB5312
else{	/// @DnDAction : YoYo Games.Rooms.Go_To_Room
	/// @DnDVersion : 1
	/// @DnDHash : 7B7F5B6C
	/// @DnDParent : 77FB5312
	/// @DnDArgument : "room" "Room1"
	/// @DnDSaveInfo : "room" "Room1"
	room_goto(Room1);}