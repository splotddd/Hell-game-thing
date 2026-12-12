/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 130AF701
/// @DnDArgument : "var" "room"
/// @DnDArgument : "value" "Main_Menu"
if (room == Main_Menu)
{
	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Pressed
	/// @DnDVersion : 1
	/// @DnDHash : 6A8D2270
	/// @DnDParent : 130AF701
	/// @DnDArgument : "key" "vk_down"
	var l6A8D2270_0 = keyboard_check_pressed(vk_down);
	if (l6A8D2270_0)
	{
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 8B2C11D4
		/// @DnDParent : 6A8D2270
		/// @DnDArgument : "expr" "(menu_selection + 1) mod 3"
		/// @DnDArgument : "var" "menu_selection"
		menu_selection = (menu_selection + 1) mod 3;
	}

	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Pressed
	/// @DnDVersion : 1
	/// @DnDHash : 58B9E201
	/// @DnDParent : 130AF701
	/// @DnDArgument : "key" "vk_up"
	var l58B9E201_0 = keyboard_check_pressed(vk_up);
	if (l58B9E201_0)
	{
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 2F6230BA
		/// @DnDParent : 58B9E201
		/// @DnDArgument : "expr" "(menu_selection + 2) mod 3"
		/// @DnDArgument : "var" "menu_selection"
		menu_selection = (menu_selection + 2) mod 3;
	}

	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Pressed
	/// @DnDVersion : 1
	/// @DnDHash : 0C2E1DA8
	/// @DnDParent : 130AF701
	/// @DnDArgument : "key" "vk_enter"
	var l0C2E1DA8_0 = keyboard_check_pressed(vk_enter);
	if (l0C2E1DA8_0)
	{
		/// @DnDAction : YoYo Games.Common.If_Variable
		/// @DnDVersion : 1
		/// @DnDHash : 805EE76A
		/// @DnDParent : 0C2E1DA8
		/// @DnDArgument : "var" "menu_selection"
		/// @DnDArgument : "value" "0"
		if (menu_selection == 0)
		{
			/// @DnDAction : YoYo Games.Rooms.Go_To_Room
			/// @DnDVersion : 1
			/// @DnDHash : B730C481
			/// @DnDParent : 805EE76A
			/// @DnDArgument : "room" "Save_Screen"
			/// @DnDSaveInfo : "room" "Save_Screen"
			room_goto(Save_Screen);
		}

		/// @DnDAction : YoYo Games.Common.If_Variable
		/// @DnDVersion : 1
		/// @DnDHash : 2AE9D5C3
		/// @DnDParent : 0C2E1DA8
		/// @DnDArgument : "var" "menu_selection"
		/// @DnDArgument : "value" "1"
		if (menu_selection == 1)
		{
			/// @DnDAction : YoYo Games.Rooms.Go_To_Room
			/// @DnDVersion : 1
			/// @DnDHash : 3D799E1C
			/// @DnDParent : 2AE9D5C3
			/// @DnDArgument : "room" "Settings"
			/// @DnDSaveInfo : "room" "Settings"
			room_goto(Settings);
		}

		/// @DnDAction : YoYo Games.Common.If_Variable
		/// @DnDVersion : 1
		/// @DnDHash : 31C4374A
		/// @DnDParent : 0C2E1DA8
		/// @DnDArgument : "var" "menu_selection"
		/// @DnDArgument : "value" "2"
		if (menu_selection == 2)
		{
			/// @DnDAction : YoYo Games.Rooms.Go_To_Room
			/// @DnDVersion : 1
			/// @DnDHash : C497D41E
			/// @DnDParent : 31C4374A
			/// @DnDArgument : "room" "Credits"
			/// @DnDSaveInfo : "room" "Credits"
			room_goto(Credits);
		}
	}
}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 39E76C20
/// @DnDArgument : "var" "room"
/// @DnDArgument : "value" "Settings"
if (room == Settings)
{
	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Pressed
	/// @DnDVersion : 1
	/// @DnDHash : 4F3B1960
	/// @DnDParent : 39E76C20
	/// @DnDArgument : "key" "ord("Z")"
	var l4F3B1960_0 = keyboard_check_pressed(ord("Z"));
	if (l4F3B1960_0)
	{
		/// @DnDAction : YoYo Games.Rooms.Go_To_Room
		/// @DnDVersion : 1
		/// @DnDHash : 909D15AE
		/// @DnDParent : 4F3B1960
		/// @DnDArgument : "room" "Main_Menu"
		/// @DnDSaveInfo : "room" "Main_Menu"
		room_goto(Main_Menu);
	}
}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 7E50816A
/// @DnDArgument : "var" "room"
/// @DnDArgument : "value" "Credits"
if (room == Credits)
{
	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Pressed
	/// @DnDVersion : 1
	/// @DnDHash : 576D9870
	/// @DnDParent : 7E50816A
	/// @DnDArgument : "key" "ord("Z")"
	var l576D9870_0 = keyboard_check_pressed(ord("Z"));
	if (l576D9870_0)
	{
		/// @DnDAction : YoYo Games.Rooms.Go_To_Room
		/// @DnDVersion : 1
		/// @DnDHash : 38D8937B
		/// @DnDParent : 576D9870
		/// @DnDArgument : "room" "Main_Menu"
		/// @DnDSaveInfo : "room" "Main_Menu"
		room_goto(Main_Menu);
	}
}
