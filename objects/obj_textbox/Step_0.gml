/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 77B5D0A1
/// @DnDArgument : "code" "if (dialogue_mode == "CHOICE") {$(13_10)    var _choice_count = array_length(dialogue_words);$(13_10)    if (keyboard_check_pressed(vk_left)) dialogue_choice = (dialogue_choice + _choice_count - 1) mod _choice_count;$(13_10)    if (keyboard_check_pressed(vk_right)) dialogue_choice = (dialogue_choice + 1) mod _choice_count;$(13_10)    if (keyboard_check_pressed(vk_enter)) {$(13_10)        var _choice = dialogue_choice;$(13_10)        global.dialogue_answer = dialogue_words[_choice];$(13_10)        global.dialogue_event = dialogue_events[_choice];$(13_10)        global.dialogue_npc = npc_name;$(13_10)        if (dialogue_source != noone && instance_exists(dialogue_source)) {$(13_10)            with (dialogue_source) {$(13_10)                dialogue_last_answer = other.dialogue_words[_choice];$(13_10)                dialogue_last_event = other.dialogue_events[_choice];$(13_10)            }$(13_10)        }$(13_10)        if (global.dialogue_event == "guardian_fight") {$(13_10)            // TODO: Add the Guardian Angel fight setup in Fight_Room later.$(13_10)            if (Fade_room_effect.fade_state == 0) {$(13_10)                Fade_room_effect.target_room = Fight_Room;$(13_10)                Fade_room_effect.fade_state = 1;$(13_10)            }$(13_10)            instance_destroy();$(13_10)            exit;$(13_10)        }$(13_10)        if (global.dialogue_event == "guardian_leave") {$(13_10)            instance_destroy();$(13_10)            exit;$(13_10)        }$(13_10)        current_text = dialogue_replies[_choice];$(13_10)        char_count = 0;$(13_10)        dialogue_mode = "RESPONSE";$(13_10)    }$(13_10)    exit;$(13_10)}$(13_10)"
if (dialogue_mode == "CHOICE") {
    var _choice_count = array_length(dialogue_words);
    if (keyboard_check_pressed(vk_left)) dialogue_choice = (dialogue_choice + _choice_count - 1) mod _choice_count;
    if (keyboard_check_pressed(vk_right)) dialogue_choice = (dialogue_choice + 1) mod _choice_count;
    if (keyboard_check_pressed(vk_enter)) {
        var _choice = dialogue_choice;
        global.dialogue_answer = dialogue_words[_choice];
        global.dialogue_event = dialogue_events[_choice];
        global.dialogue_npc = npc_name;
        if (dialogue_source != noone && instance_exists(dialogue_source)) {
            with (dialogue_source) {
                dialogue_last_answer = other.dialogue_words[_choice];
                dialogue_last_event = other.dialogue_events[_choice];
            }
        }
        if (global.dialogue_event == "guardian_fight") {
            // TODO: Add the Guardian Angel fight setup in Fight_Room later.
            if (Fade_room_effect.fade_state == 0) {
                Fade_room_effect.target_room = Fight_Room;
                Fade_room_effect.fade_state = 1;
            }
            instance_destroy();
            exit;
        }
        if (global.dialogue_event == "guardian_leave") {
            instance_destroy();
            exit;
        }
        current_text = dialogue_replies[_choice];
        char_count = 0;
        dialogue_mode = "RESPONSE";
    }
    exit;
}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 5F35A53D
/// @DnDArgument : "var" "current_page"
/// @DnDArgument : "value" "1"
if(current_page == 1){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 760B6DDA
	/// @DnDParent : 5F35A53D
	/// @DnDArgument : "expr" "page_1"
	/// @DnDArgument : "var" "current_text"
	current_text = page_1;}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 42884FA5
/// @DnDArgument : "var" "current_page"
/// @DnDArgument : "value" "2"
if(current_page == 2){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 45C0EF06
	/// @DnDParent : 42884FA5
	/// @DnDArgument : "expr" "page_2"
	/// @DnDArgument : "var" "current_text"
	current_text = page_2;}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 6D45CD46
/// @DnDArgument : "var" "current_page"
/// @DnDArgument : "value" "3"
if(current_page == 3){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 59E43414
	/// @DnDParent : 6D45CD46
	/// @DnDArgument : "expr" "page_3"
	/// @DnDArgument : "var" "current_text"
	current_text = page_3;}

/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 68C4CB22
/// @DnDArgument : "code" "var _text_len = string_length(current_text);$(13_10)$(13_10)if (char_count < _text_len) {$(13_10)    var _prev_char = floor(char_count);$(13_10)    char_count += text_speed;$(13_10)    var _curr_char = floor(char_count);$(13_10)$(13_10)    // Only trigger when a brand-new character is revealed$(13_10)    if (_curr_char > _prev_char && voice_sound != noone) {$(13_10)        var _letter = string_char_at(current_text, _curr_char);$(13_10)$(13_10)        // 1. Play every 2nd character (change % 2 to % 3 if you want it even softer)$(13_10)        // 2. Ignore spaces and punctuation so pauses feel natural$(13_10)        if (_curr_char % 2 == 0 && _letter != " " && _letter != "." && _letter != "," && _letter != "!" && _letter != "?") {$(13_10)            $(13_10)            // Stop previous blip so rapid letters never stack and distort$(13_10)            audio_stop_sound(voice_sound);$(13_10)$(13_10)            // Play with slight organic pitch variation around the NPC's base pitch$(13_10)            var _pitch = voice_pitch * random_range(0.95, 1.05);$(13_10)            audio_play_sound(voice_sound, 1, false, 0.6, 0, _pitch);$(13_10)        }$(13_10)    }$(13_10)}$(13_10)"
var _text_len = string_length(current_text);

if (char_count < _text_len) {
    var _prev_char = floor(char_count);
    char_count += text_speed;
    var _curr_char = floor(char_count);

    // Only trigger when a brand-new character is revealed
    if (_curr_char > _prev_char && voice_sound != noone) {
        var _letter = string_char_at(current_text, _curr_char);

        // 1. Play every 2nd character (change % 2 to % 3 if you want it even softer)
        // 2. Ignore spaces and punctuation so pauses feel natural
        if (_curr_char % 2 == 0 && _letter != " " && _letter != "." && _letter != "," && _letter != "!" && _letter != "?") {
            
            // Stop previous blip so rapid letters never stack and distort
            audio_stop_sound(voice_sound);

            // Play with slight organic pitch variation around the NPC's base pitch
            var _pitch = voice_pitch * random_range(0.95, 1.05);
            audio_play_sound(voice_sound, 1, false, 0.6, 0, _pitch);
        }
    }
}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Pressed
/// @DnDVersion : 1
/// @DnDHash : 611E3241
/// @DnDArgument : "key" "vk_enter"
var l611E3241_0;l611E3241_0 = keyboard_check_pressed(vk_enter);if (l611E3241_0){	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 64A76D7B
	/// @DnDParent : 611E3241
	/// @DnDArgument : "var" "char_count"
	/// @DnDArgument : "op" "1"
	/// @DnDArgument : "value" "string_length(current_text)"
	if(char_count < string_length(current_text)){	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 7434F4CC
		/// @DnDParent : 64A76D7B
		/// @DnDArgument : "expr" "string_length(current_text)"
		/// @DnDArgument : "var" "char_count"
		char_count = string_length(current_text);}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 54C98F36
	/// @DnDParent : 611E3241
	else{	/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 1F11CABF
		/// @DnDInput : 2
		/// @DnDParent : 54C98F36
		/// @DnDArgument : "expr" "current_page + 1"
		/// @DnDArgument : "var" "current_page"
		/// @DnDArgument : "var_1" "char_count"
		current_page = current_page + 1;
		char_count = 0;
	
		/// @DnDAction : YoYo Games.Common.If_Variable
		/// @DnDVersion : 1
		/// @DnDHash : 620F8DE2
		/// @DnDParent : 54C98F36
		/// @DnDArgument : "var" "current_page"
		/// @DnDArgument : "op" "2"
		/// @DnDArgument : "value" "max_pages"
		if(current_page > max_pages){	/// @DnDAction : YoYo Games.Common.Execute_Code
	/// @DnDVersion : 1
	/// @DnDHash : 8F3C11DA
	/// @DnDParent : 620F8DE2
	/// @DnDArgument : "code" "if (array_length(dialogue_words) > 0 && dialogue_mode == "INTRO") {$(13_10)    dialogue_mode = "CHOICE";$(13_10)    dialogue_choice = 0;$(13_10)    // The third NPC page is the question; keep it visible while choices appear.$(13_10)    current_text = dialogue_question;$(13_10)    char_count = string_length(current_text);$(13_10)    exit;$(13_10)}$(13_10)"
	if (array_length(dialogue_words) > 0 && dialogue_mode == "INTRO") {
		dialogue_mode = "CHOICE";
		dialogue_choice = 0;
		// The third NPC page is the question; keep it visible while choices appear.
		current_text = dialogue_question;
		char_count = string_length(current_text);
		exit;
	}
	/// @DnDAction : YoYo Games.Instances.Destroy_Instance
			/// @DnDVersion : 1
			/// @DnDHash : 2947376E
			/// @DnDParent : 620F8DE2
			instance_destroy();}}}
