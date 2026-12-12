/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 2EE03BB5
/// @DnDArgument : "code" "// EDITABLE BATTLE SETTINGS$(13_10)// Tune these values here. The four existing room arrows remain the fixed markers.$(13_10)song_bpm = 132;$(13_10)rhythm_note_count = 16;$(13_10)rhythm_note_speed = 6.67;$(13_10)rhythm_safe_frames = 10;$(13_10)rhythm_hit_window = rhythm_note_speed * rhythm_safe_frames;$(13_10)rhythm_random_pattern = true;$(13_10)rhythm_pattern = [0, 1, 2, 3, 0, 2, 1, 3, 2, 0, 3, 1, 0, 1, 2, 3];$(13_10)slash_base_damage = 8;$(13_10)slash_damage_per_hit = 2;$(13_10)purify_base_damage = 5;$(13_10)purify_damage_per_hit = 1;$(13_10)purify_percent_max = 100;$(13_10)purify_miss_penalty_percent = 100;$(13_10)$(13_10)// Battle state and encounter values.$(13_10)battle_state = "MAIN_MENU";$(13_10)menu_index = 0;$(13_10)chosen_action = "";$(13_10)$(13_10)enemy_hp = 50;$(13_10)enemy_max_hp = 50;$(13_10)enemy_corruption = 100;$(13_10)enemy_tired = false;$(13_10)$(13_10)rhythm_timer = 0;$(13_10)rhythm_spawn_timer = 0;$(13_10)rhythm_spawn_interval = max(1, round(game_get_speed(gamespeed_fps) * 60 / song_bpm));$(13_10)rhythm_notes_spawned = 0;$(13_10)rhythm_notes_hit = 0;$(13_10)rhythm_notes_missed = 0;$(13_10)rhythm_pending = 0;$(13_10)rhythm_target_y = 290.667;$(13_10)rhythm_result_timer = 0;$(13_10)rhythm_feedback = "Choose an action";$(13_10)rhythm_feedback_timer = 0;$(13_10)$(13_10)lane_x = [42.67, 85.33, 128, 170.67];$(13_10)lane_objects = [obj_arrow_red, obj_arrow_yellow, obj_arrow_green, obj_arrow_blue];$(13_10)lane_keys = [vk_left, vk_up, vk_down, vk_right];$(13_10)$(13_10)layer_set_visible("UI_Attack_Menu", false);$(13_10)instance_deactivate_layer("UI_Attack_Menu");$(13_10)layer_set_visible("UI_Magic_Menu", false);$(13_10)instance_deactivate_layer("UI_Magic_Menu");$(13_10)layer_set_visible("UI_Item_Menu", false);$(13_10)instance_deactivate_layer("UI_Item_Menu");$(13_10)layer_set_visible("Arrows", false);$(13_10)instance_deactivate_layer("Arrows");$(13_10)$(13_10)music_inst = audio_play_sound(Fight_MAX, 0, true, 1.0);$(13_10)"
// EDITABLE BATTLE SETTINGS
// Tune these values here. The four existing room arrows remain the fixed markers.
song_bpm = 132;
rhythm_note_count = 16;
rhythm_note_speed = 6.67;
rhythm_safe_frames = 10;
rhythm_hit_window = rhythm_note_speed * rhythm_safe_frames;
rhythm_random_pattern = true;
rhythm_pattern = [0, 1, 2, 3, 0, 2, 1, 3, 2, 0, 3, 1, 0, 1, 2, 3];
slash_base_damage = 8;
slash_damage_per_hit = 2;
purify_base_damage = 5;
purify_damage_per_hit = 1;
purify_percent_max = 100;
purify_miss_penalty_percent = 100;

// Battle state and encounter values.
battle_state = "MAIN_MENU";
menu_index = 0;
chosen_action = "";

enemy_hp = 50;
enemy_max_hp = 50;
enemy_corruption = 100;
enemy_tired = false;

rhythm_timer = 0;
rhythm_spawn_timer = 0;
rhythm_spawn_interval = max(1, round(game_get_speed(gamespeed_fps) * 60 / song_bpm));
rhythm_notes_spawned = 0;
rhythm_notes_hit = 0;
rhythm_notes_missed = 0;
rhythm_pending = 0;
rhythm_target_y = 290.667;
rhythm_result_timer = 0;
rhythm_feedback = "Choose an action";
rhythm_feedback_timer = 0;

lane_x = [42.67, 85.33, 128, 170.67];
lane_objects = [obj_arrow_red, obj_arrow_yellow, obj_arrow_green, obj_arrow_blue];
lane_keys = [vk_left, vk_up, vk_down, vk_right];

layer_set_visible("UI_Attack_Menu", false);
instance_deactivate_layer("UI_Attack_Menu");
layer_set_visible("UI_Magic_Menu", false);
instance_deactivate_layer("UI_Magic_Menu");
layer_set_visible("UI_Item_Menu", false);
instance_deactivate_layer("UI_Item_Menu");
layer_set_visible("Arrows", false);
instance_deactivate_layer("Arrows");

audio_stop_sound(Fields_Music);
music_inst = audio_play_sound(Fight_MAX, 0, true, 1.0);

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 1F8A5C31
/// @DnDArgument : "var" "player_max_hp"
/// @DnDArgument : "expr" "100"
player_max_hp = 100;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 27C3D421
/// @DnDArgument : "var" "player_hp"
/// @DnDArgument : "expr" "player_max_hp"
player_hp = player_max_hp;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 5E8B72A9
/// @DnDArgument : "var" "player_miss_damage"
/// @DnDArgument : "expr" "5"
player_miss_damage = 5;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 74A1C0E2
/// @DnDArgument : "var" "rhythm_note_speed"
/// @DnDArgument : "expr" "4.0"
rhythm_note_speed = 4.0;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 4B9D33F1
/// @DnDArgument : "var" "rhythm_hit_window"
/// @DnDArgument : "expr" "40"
rhythm_hit_window = 40;
