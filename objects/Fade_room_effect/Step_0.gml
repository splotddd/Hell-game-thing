/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 7B3A2684
/// @DnDArgument : "var" "fade_state"
/// @DnDArgument : "value" "1"
if(fade_state == 1){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 70914528
	/// @DnDParent : 7B3A2684
	/// @DnDArgument : "expr" "fade_alpha + fade_speed"
	/// @DnDArgument : "var" "fade_alpha"
	fade_alpha = fade_alpha + fade_speed;

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 661F25AE
	/// @DnDParent : 7B3A2684
	/// @DnDArgument : "var" "fade_alpha"
	/// @DnDArgument : "op" "4"
	/// @DnDArgument : "value" "1"
	if(fade_alpha >= 1){	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 295FB225
		/// @DnDInput : 2
		/// @DnDParent : 661F25AE
		/// @DnDArgument : "expr" "1"
		/// @DnDArgument : "expr_1" "-1"
		/// @DnDArgument : "var" "fade_alpha"
		/// @DnDArgument : "var_1" "fade_state"
		fade_alpha = 1;
		fade_state = -1;
	
		/// @DnDAction : YoYo Games.Common.Execute_Code
		/// @DnDVersion : 1
		/// @DnDHash : 5AF8420C
		/// @DnDParent : 661F25AE
		/// @DnDArgument : "code" "room_goto(target_room);"
		room_goto(target_room);}}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 1AB5B2A0
/// @DnDArgument : "var" "fade_state"
/// @DnDArgument : "value" "-1"
if(fade_state == -1){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 3F7FBC7B
	/// @DnDParent : 1AB5B2A0
	/// @DnDArgument : "expr" "fade_alpha - fade_speed"
	/// @DnDArgument : "var" "fade_alpha"
	fade_alpha = fade_alpha - fade_speed;

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 54A60B29
	/// @DnDParent : 1AB5B2A0
	/// @DnDArgument : "var" "fade_alpha"
	/// @DnDArgument : "op" "3"
	if(fade_alpha <= 0){	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 05C53FBE
		/// @DnDInput : 2
		/// @DnDParent : 54A60B29
		/// @DnDArgument : "var" "fade_alpha"
		/// @DnDArgument : "var_1" "fade_state"
		fade_alpha = 0;
		fade_state = 0;}}

// Keep the field song running across the three Covatousness Fields rooms.
var _in_fields = (room == Room1 || room == Purg_entrance || room == Secret_Item1);
if (_in_fields) {
	if (!audio_is_playing(Fields_Music)) {
		audio_play_sound(Fields_Music, 0, true, 1.0);
	}
} else if (audio_is_playing(Fields_Music)) {
	audio_stop_sound(Fields_Music);
}
