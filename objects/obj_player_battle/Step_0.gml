/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 508CA47D
/// @DnDArgument : "code" "// Deltarune-style action menu with an FNF-style four-lane timing round.$(13_10)if (rhythm_feedback_timer > 0) rhythm_feedback_timer--;$(13_10)$(13_10)if (battle_state == "MAIN_MENU") {$(13_10)    if (keyboard_check_pressed(vk_right)) menu_index = (menu_index + 1) mod 3;$(13_10)    if (keyboard_check_pressed(vk_left)) menu_index = (menu_index + 2) mod 3;$(13_10)$(13_10)    if (keyboard_check_pressed(vk_enter)) {$(13_10)        if (menu_index == 0) {$(13_10)            battle_state = "ATTACK_MENU";$(13_10)            layer_set_visible("UI_Main_Menu", false);$(13_10)            instance_deactivate_layer("UI_Main_Menu");$(13_10)            layer_set_visible("UI_Attack_Menu", true);$(13_10)            instance_activate_layer("UI_Attack_Menu");$(13_10)            rhythm_feedback = "SLASH";$(13_10)        } else if (menu_index == 1) {$(13_10)            battle_state = "MAGIC_MENU";$(13_10)            layer_set_visible("UI_Main_Menu", false);$(13_10)            instance_deactivate_layer("UI_Main_Menu");$(13_10)            layer_set_visible("UI_Magic_Menu", true);$(13_10)            instance_activate_layer("UI_Magic_Menu");$(13_10)            rhythm_feedback = "PURIFY";$(13_10)        } else {$(13_10)            rhythm_feedback = "No items yet";$(13_10)            rhythm_feedback_timer = 90;$(13_10)        }$(13_10)    }$(13_10)}$(13_10)else if (battle_state == "ATTACK_MENU" || battle_state == "MAGIC_MENU") {$(13_10)    // Slash and Purify are the existing action choices in their respective layers.$(13_10)    if (keyboard_check_pressed(vk_enter)) {$(13_10)        chosen_action = (battle_state == "ATTACK_MENU") ? "SLASH" : "PURIFY";$(13_10)        layer_set_visible("UI_Attack_Menu", false);$(13_10)        instance_deactivate_layer("UI_Attack_Menu");$(13_10)        layer_set_visible("UI_Magic_Menu", false);$(13_10)        instance_deactivate_layer("UI_Magic_Menu");$(13_10)$(13_10)        // Clear leftover moving notes, preserving the four room-placed lane markers.$(13_10)        with (obj_arrow_red) if (variable_instance_exists(id, "is_note") && is_note) instance_destroy();$(13_10)        with (obj_arrow_yellow) if (variable_instance_exists(id, "is_note") && is_note) instance_destroy();$(13_10)        with (obj_arrow_green) if (variable_instance_exists(id, "is_note") && is_note) instance_destroy();$(13_10)        with (obj_arrow_blue) if (variable_instance_exists(id, "is_note") && is_note) instance_destroy();$(13_10)$(13_10)        rhythm_notes_spawned = 0;$(13_10)        rhythm_notes_hit = 0;$(13_10)        rhythm_notes_missed = 0;$(13_10)        rhythm_spawn_timer = 0;$(13_10)        rhythm_result_timer = 0;$(13_10)        battle_state = "RHYTHM_PHASE";$(13_10)        layer_set_visible("Arrows", true);$(13_10)        instance_activate_layer("Arrows");$(13_10)        rhythm_feedback = (chosen_action == "SLASH") ? "SLASH! Hit the arrows!" : "PURIFY! Hit the arrows!";$(13_10)        rhythm_feedback_timer = 120;$(13_10)    }$(13_10)}$(13_10)else if (battle_state == "RHYTHM_PHASE") {$(13_10)    // Spawn the same color-coded arrow objects already used as lane markers.$(13_10)    rhythm_spawn_timer++;$(13_10)    if (rhythm_notes_spawned < rhythm_note_count && rhythm_spawn_timer >= rhythm_spawn_interval) {$(13_10)        rhythm_spawn_timer = 0;$(13_10)        var _lane = 0;$(13_10)        if (rhythm_random_pattern) {$(13_10)            _lane = irandom(3);$(13_10)        } else {$(13_10)            _lane = rhythm_pattern[rhythm_notes_spawned mod array_length(rhythm_pattern)];$(13_10)        }$(13_10)        var _note = instance_create_layer(lane_x[_lane], -32, "Arrows", lane_objects[_lane]);$(13_10)        _note.image_xscale = 1.0;$(13_10)        _note.image_yscale = 1.0;$(13_10)        _note.is_note = true;$(13_10)        _note.lane = _lane;$(13_10)        rhythm_notes_spawned++;$(13_10)    }$(13_10)$(13_10)    // Move active notes and count missed notes when they pass the timing window.$(13_10)    var _battle = id;$(13_10)    with (obj_arrow_red) {$(13_10)        if (variable_instance_exists(id, "is_note") && is_note) {$(13_10)            y += _battle.rhythm_note_speed;$(13_10)            if (y > _battle.rhythm_target_y + _battle.rhythm_hit_window) {$(13_10)                _battle.rhythm_notes_missed++;$(13_10)                var _miss_pitch = random_range(0.25, 0.40);$(13_10)                audio_play_sound(Blip_Hit_1, 1, false, 1.0, 0, _miss_pitch);$(13_10)                _battle.rhythm_feedback = "MISS";$(13_10)                _battle.rhythm_feedback_timer = 18;$(13_10)                instance_destroy();$(13_10)            }$(13_10)        }$(13_10)    }$(13_10)    with (obj_arrow_yellow) {$(13_10)        if (variable_instance_exists(id, "is_note") && is_note) {$(13_10)            y += _battle.rhythm_note_speed;$(13_10)            if (y > _battle.rhythm_target_y + _battle.rhythm_hit_window) {$(13_10)                _battle.rhythm_notes_missed++;$(13_10)                var _miss_pitch = random_range(0.25, 0.40);$(13_10)                audio_play_sound(Blip_Hit_1, 1, false, 1.0, 0, _miss_pitch);$(13_10)                _battle.rhythm_feedback = "MISS";$(13_10)                _battle.rhythm_feedback_timer = 18;$(13_10)                instance_destroy();$(13_10)            }$(13_10)        }$(13_10)    }$(13_10)    with (obj_arrow_green) {$(13_10)        if (variable_instance_exists(id, "is_note") && is_note) {$(13_10)            y += _battle.rhythm_note_speed;$(13_10)            if (y > _battle.rhythm_target_y + _battle.rhythm_hit_window) {$(13_10)                _battle.rhythm_notes_missed++;$(13_10)                var _miss_pitch = random_range(0.25, 0.40);$(13_10)                audio_play_sound(Blip_Hit_1, 1, false, 1.0, 0, _miss_pitch);$(13_10)                _battle.rhythm_feedback = "MISS";$(13_10)                _battle.rhythm_feedback_timer = 18;$(13_10)                instance_destroy();$(13_10)            }$(13_10)        }$(13_10)    }$(13_10)    with (obj_arrow_blue) {$(13_10)        if (variable_instance_exists(id, "is_note") && is_note) {$(13_10)            y += _battle.rhythm_note_speed;$(13_10)            if (y > _battle.rhythm_target_y + _battle.rhythm_hit_window) {$(13_10)                _battle.rhythm_notes_missed++;$(13_10)                var _miss_pitch = random_range(0.25, 0.40);$(13_10)                audio_play_sound(Blip_Hit_1, 1, false, 1.0, 0, _miss_pitch);$(13_10)                _battle.rhythm_feedback = "MISS";$(13_10)                _battle.rhythm_feedback_timer = 18;$(13_10)                instance_destroy();$(13_10)            }$(13_10)        }$(13_10)    }$(13_10)$(13_10)    // Lane keys: Left, Down, Up, Right. Only the closest note in that lane can score.$(13_10)    for (var _key_lane = 0; _key_lane < 4; _key_lane++) {$(13_10)        if (keyboard_check_pressed(lane_keys[_key_lane])) {$(13_10)            var _best_note = noone;$(13_10)            var _best_distance = 100000;$(13_10)            var _object = lane_objects[_key_lane];$(13_10)            var _count = instance_number(_object);$(13_10)            for (var _i = 0; _i < _count; _i++) {$(13_10)                var _candidate = instance_find(_object, _i);$(13_10)                if (_candidate != noone && variable_instance_exists(_candidate, "is_note") && _candidate.is_note) {$(13_10)                    var _distance = abs(_candidate.y - rhythm_target_y);$(13_10)                    if (_distance < _best_distance) {$(13_10)                        _best_distance = _distance;$(13_10)                        _best_note = _candidate;$(13_10)                    }$(13_10)                }$(13_10)            }$(13_10)            if (_best_note != noone && _best_note.y >= rhythm_target_y - rhythm_hit_window && _best_note.y <= rhythm_target_y + rhythm_hit_window) {$(13_10)                var _hit_credit = 1.0;$(13_10)                with (_best_note) instance_destroy();$(13_10)                rhythm_notes_hit += _hit_credit;$(13_10)                rhythm_feedback = "HIT!";$(13_10)                rhythm_feedback_timer = 18;$(13_10)            }$(13_10)        }$(13_10)    }$(13_10)$(13_10)    // Finish after the last note has either been hit or passed the marker.$(13_10)    rhythm_pending = 0;$(13_10)    with (obj_arrow_red) if (variable_instance_exists(id, "is_note") && is_note) _battle.rhythm_pending++;$(13_10)    with (obj_arrow_yellow) if (variable_instance_exists(id, "is_note") && is_note) _battle.rhythm_pending++;$(13_10)    with (obj_arrow_green) if (variable_instance_exists(id, "is_note") && is_note) _battle.rhythm_pending++;$(13_10)    with (obj_arrow_blue) if (variable_instance_exists(id, "is_note") && is_note) _battle.rhythm_pending++;$(13_10)    if (rhythm_notes_spawned >= rhythm_note_count && rhythm_pending == 0) {$(13_10)        if (chosen_action == "SLASH") {$(13_10)            var _slash_damage = slash_base_damage + rhythm_notes_hit * slash_damage_per_hit;$(13_10)            enemy_hp = max(0, enemy_hp - _slash_damage);$(13_10)            rhythm_feedback = "SLASH dealt " + string(_slash_damage) + " damage!";$(13_10)        } else {$(13_10)            // Purification is strongest with few misses; a fully clean run clears corruption.$(13_10)            var _purify_amount = clamp(round(purify_percent_max - (rhythm_notes_missed / max(1, rhythm_note_count)) * purify_miss_penalty_percent), 0, purify_percent_max);$(13_10)            enemy_corruption = max(0, enemy_corruption - _purify_amount);$(13_10)            var _purify_damage = purify_base_damage + rhythm_notes_hit * purify_damage_per_hit;$(13_10)            enemy_hp = max(0, enemy_hp - _purify_damage);$(13_10)            rhythm_feedback = "Purified " + string(_purify_amount) + "%!";$(13_10)            enemy_tired = (enemy_corruption <= 25);$(13_10)        }$(13_10)        layer_set_visible("Arrows", false);$(13_10)        instance_deactivate_layer("Arrows");$(13_10)        rhythm_result_timer = 120;$(13_10)        battle_state = (enemy_hp <= 0) ? "VICTORY" : "RESULT";$(13_10)    }$(13_10)}$(13_10)else if (battle_state == "RESULT" || battle_state == "VICTORY") {$(13_10)    if (rhythm_result_timer > 0) rhythm_result_timer--;$(13_10)    if (rhythm_result_timer <= 0 || keyboard_check_pressed(vk_enter)) {$(13_10)        if (battle_state == "VICTORY") {$(13_10)            rhythm_feedback = "The enemy is defeated!";$(13_10)            rhythm_feedback_timer = 999999;$(13_10)        } else {$(13_10)            battle_state = "MAIN_MENU";$(13_10)            layer_set_visible("UI_Main_Menu", true);$(13_10)            instance_activate_layer("UI_Main_Menu");$(13_10)            rhythm_feedback = "Choose your next action";$(13_10)            rhythm_feedback_timer = 90;$(13_10)        }$(13_10)    }$(13_10)}$(13_10)$(13_10)// Z backs out of action menus. Do not cancel a rhythm round mid-note.$(13_10)if (keyboard_check_pressed(ord("Z")) && (battle_state == "ATTACK_MENU" || battle_state == "MAGIC_MENU")) {$(13_10)    layer_set_visible("UI_Attack_Menu", false);$(13_10)    instance_deactivate_layer("UI_Attack_Menu");$(13_10)    layer_set_visible("UI_Magic_Menu", false);$(13_10)    instance_deactivate_layer("UI_Magic_Menu");$(13_10)    layer_set_visible("UI_Main_Menu", true);$(13_10)    instance_activate_layer("UI_Main_Menu");$(13_10)    battle_state = "MAIN_MENU";$(13_10)}$(13_10)"
// Deltarune-style action menu with an FNF-style four-lane timing round.
if (rhythm_feedback_timer > 0) rhythm_feedback_timer--;

if (battle_state == "MAIN_MENU") {
    if (keyboard_check_pressed(vk_right)) menu_index = (menu_index + 1) mod 3;
    if (keyboard_check_pressed(vk_left)) menu_index = (menu_index + 2) mod 3;

    if (keyboard_check_pressed(vk_enter)) {
        if (menu_index == 0) {
            battle_state = "ATTACK_MENU";
            layer_set_visible("UI_Main_Menu", false);
            instance_deactivate_layer("UI_Main_Menu");
            layer_set_visible("UI_Attack_Menu", true);
            instance_activate_layer("UI_Attack_Menu");
            rhythm_feedback = "SLASH";
        } else if (menu_index == 1) {
            battle_state = "MAGIC_MENU";
            layer_set_visible("UI_Main_Menu", false);
            instance_deactivate_layer("UI_Main_Menu");
            layer_set_visible("UI_Magic_Menu", true);
            instance_activate_layer("UI_Magic_Menu");
            rhythm_feedback = "PURIFY";
        } else {
            rhythm_feedback = "No items yet";
            rhythm_feedback_timer = 90;
        }
    }
}
else if (battle_state == "ATTACK_MENU" || battle_state == "MAGIC_MENU") {
    // Slash and Purify are the existing action choices in their respective layers.
    if (keyboard_check_pressed(vk_enter)) {
        chosen_action = (battle_state == "ATTACK_MENU") ? "SLASH" : "PURIFY";
        layer_set_visible("UI_Attack_Menu", false);
        instance_deactivate_layer("UI_Attack_Menu");
        layer_set_visible("UI_Magic_Menu", false);
        instance_deactivate_layer("UI_Magic_Menu");

        // Clear leftover moving notes, preserving the four room-placed lane markers.
        with (obj_arrow_red) if (variable_instance_exists(id, "is_note") && is_note) instance_destroy();
        with (obj_arrow_yellow) if (variable_instance_exists(id, "is_note") && is_note) instance_destroy();
        with (obj_arrow_green) if (variable_instance_exists(id, "is_note") && is_note) instance_destroy();
        with (obj_arrow_blue) if (variable_instance_exists(id, "is_note") && is_note) instance_destroy();

        rhythm_notes_spawned = 0;
        rhythm_notes_hit = 0;
        rhythm_notes_missed = 0;
        rhythm_spawn_timer = 0;
        rhythm_result_timer = 0;
        battle_state = "RHYTHM_PHASE";
        layer_set_visible("Arrows", true);
        instance_activate_layer("Arrows");
        rhythm_feedback = (chosen_action == "SLASH") ? "SLASH! Hit the arrows!" : "PURIFY! Hit the arrows!";
        rhythm_feedback_timer = 120;
    }
}
else if (battle_state == "RHYTHM_PHASE") {
    // Spawn the same color-coded arrow objects already used as lane markers.
    rhythm_spawn_timer++;
    if (rhythm_notes_spawned < rhythm_note_count && rhythm_spawn_timer >= rhythm_spawn_interval) {
        rhythm_spawn_timer = 0;
        var _lane = 0;
        if (rhythm_random_pattern) {
            _lane = irandom(3);
        } else {
            _lane = rhythm_pattern[rhythm_notes_spawned mod array_length(rhythm_pattern)];
        }
        var _note = instance_create_layer(lane_x[_lane], -32, "Arrows", lane_objects[_lane]);
        _note.image_xscale = 1.0;
        _note.image_yscale = 1.0;
        _note.is_note = true;
        _note.lane = _lane;
        rhythm_notes_spawned++;
    }

    // Move active notes and count missed notes when they pass the timing window.
    var _battle = id;
    with (obj_arrow_red) {
        if (variable_instance_exists(id, "is_note") && is_note) {
            y += _battle.rhythm_note_speed;
            if (y > _battle.rhythm_target_y + _battle.rhythm_hit_window) {
                _battle.rhythm_notes_missed++;
                var _miss_pitch = random_range(0.25, 0.40);
                audio_play_sound(Blip_Hit_1, 1, false, 1.0, 0, _miss_pitch);
                _battle.rhythm_feedback = "MISS";
                _battle.rhythm_feedback_timer = 18;
                instance_destroy();
            }
        }
    }
    with (obj_arrow_yellow) {
        if (variable_instance_exists(id, "is_note") && is_note) {
            y += _battle.rhythm_note_speed;
            if (y > _battle.rhythm_target_y + _battle.rhythm_hit_window) {
                _battle.rhythm_notes_missed++;
                var _miss_pitch = random_range(0.25, 0.40);
                audio_play_sound(Blip_Hit_1, 1, false, 1.0, 0, _miss_pitch);
                _battle.rhythm_feedback = "MISS";
                _battle.rhythm_feedback_timer = 18;
                instance_destroy();
            }
        }
    }
    with (obj_arrow_green) {
        if (variable_instance_exists(id, "is_note") && is_note) {
            y += _battle.rhythm_note_speed;
            if (y > _battle.rhythm_target_y + _battle.rhythm_hit_window) {
                _battle.rhythm_notes_missed++;
                var _miss_pitch = random_range(0.25, 0.40);
                audio_play_sound(Blip_Hit_1, 1, false, 1.0, 0, _miss_pitch);
                _battle.rhythm_feedback = "MISS";
                _battle.rhythm_feedback_timer = 18;
                instance_destroy();
            }
        }
    }
    with (obj_arrow_blue) {
        if (variable_instance_exists(id, "is_note") && is_note) {
            y += _battle.rhythm_note_speed;
            if (y > _battle.rhythm_target_y + _battle.rhythm_hit_window) {
                _battle.rhythm_notes_missed++;
                var _miss_pitch = random_range(0.25, 0.40);
                audio_play_sound(Blip_Hit_1, 1, false, 1.0, 0, _miss_pitch);
                _battle.rhythm_feedback = "MISS";
                _battle.rhythm_feedback_timer = 18;
                instance_destroy();
            }
        }
    }

    // Lane keys: Left, Down, Up, Right. Only the closest note in that lane can score.
    for (var _key_lane = 0; _key_lane < 4; _key_lane++) {
        if (keyboard_check_pressed(lane_keys[_key_lane])) {
            var _best_note = noone;
            var _best_distance = 100000;
            var _object = lane_objects[_key_lane];
            var _count = instance_number(_object);
            for (var _i = 0; _i < _count; _i++) {
                var _candidate = instance_find(_object, _i);
                if (_candidate != noone && variable_instance_exists(_candidate, "is_note") && _candidate.is_note) {
                    var _distance = abs(_candidate.y - rhythm_target_y);
                    if (_distance < _best_distance) {
                        _best_distance = _distance;
                        _best_note = _candidate;
                    }
                }
            }
            if (_best_note != noone && _best_note.y >= rhythm_target_y - rhythm_hit_window && _best_note.y <= rhythm_target_y + rhythm_hit_window) {
                var _hit_pitch = random_range(0.55, 1.55);
                audio_play_sound(Blip_Hit, 1, false, 1.0, 0, _hit_pitch);
                var _hit_credit = 1.0;
                with (_best_note) instance_destroy();
                rhythm_notes_hit += _hit_credit;
                rhythm_feedback = "HIT!";
                rhythm_feedback_timer = 18;
            }
        }
    }

    // Finish after the last note has either been hit or passed the marker.
    rhythm_pending = 0;
    with (obj_arrow_red) if (variable_instance_exists(id, "is_note") && is_note) _battle.rhythm_pending++;
    with (obj_arrow_yellow) if (variable_instance_exists(id, "is_note") && is_note) _battle.rhythm_pending++;
    with (obj_arrow_green) if (variable_instance_exists(id, "is_note") && is_note) _battle.rhythm_pending++;
    with (obj_arrow_blue) if (variable_instance_exists(id, "is_note") && is_note) _battle.rhythm_pending++;
    if (rhythm_notes_spawned >= rhythm_note_count && rhythm_pending == 0) {
        // Missed notes are attacks against the player; update the visible player health bar.
        player_hp = max(0, player_hp - rhythm_notes_missed * player_miss_damage);
        var _had_save = file_exists("save1.ini");

        if (chosen_action == "SLASH") {
            // Keep this route counter hidden in the existing save file.
            ini_open("save1.ini");
            if (!_had_save) {
                ini_write_string("Player", "Name", variable_global_exists("player_name") ? global.player_name : "Arie");
                ini_write_real("Player", "LV", variable_global_exists("player_lvl") ? global.player_lvl : 1);
                ini_write_real("Player", "Room", Fight_Room);
            }
            var _attack_ticks = ini_read_real("SinfulRoute", "AttackTicks", 0);
            ini_write_real("SinfulRoute", "AttackTicks", _attack_ticks + 1);
            ini_close();

            var _slash_damage = slash_base_damage + rhythm_notes_hit * slash_damage_per_hit;
            enemy_hp = max(0, enemy_hp - _slash_damage);
            rhythm_feedback = "SLASH dealt " + string(_slash_damage) + " damage!";
        } else {
            // Keep this route counter hidden in the existing save file.
            ini_open("save1.ini");
            if (!_had_save) {
                ini_write_string("Player", "Name", variable_global_exists("player_name") ? global.player_name : "Arie");
                ini_write_real("Player", "LV", variable_global_exists("player_lvl") ? global.player_lvl : 1);
                ini_write_real("Player", "Room", Fight_Room);
            }
            var _magic_ticks = ini_read_real("HeavenlyRoute", "MagicTicks", 0);
            ini_write_real("HeavenlyRoute", "MagicTicks", _magic_ticks + 1);
            ini_close();

            // Purification is strongest with few misses; a fully clean run clears corruption.
            var _purify_amount = clamp(round(purify_percent_max - (rhythm_notes_missed / max(1, rhythm_note_count)) * purify_miss_penalty_percent), 0, purify_percent_max);
            enemy_corruption = max(0, enemy_corruption - _purify_amount);
            var _purify_damage = purify_base_damage + rhythm_notes_hit * purify_damage_per_hit;
            enemy_hp = max(0, enemy_hp - _purify_damage);
            rhythm_feedback = "Purified " + string(_purify_amount) + "%!";
            enemy_tired = (enemy_corruption <= 25);
        }
        layer_set_visible("Arrows", false);
        instance_deactivate_layer("Arrows");
        rhythm_result_timer = 120;
        battle_state = (enemy_hp <= 0) ? "VICTORY" : "RESULT";
    }
}
else if (battle_state == "RESULT" || battle_state == "VICTORY") {
    if (rhythm_result_timer > 0) rhythm_result_timer--;
    if (rhythm_result_timer <= 0 || keyboard_check_pressed(vk_enter)) {
        if (battle_state == "VICTORY") {
            rhythm_feedback = "The enemy is defeated!";
            rhythm_feedback_timer = 999999;
        } else {
            battle_state = "MAIN_MENU";
            layer_set_visible("UI_Main_Menu", true);
            instance_activate_layer("UI_Main_Menu");
            rhythm_feedback = "Choose your next action";
            rhythm_feedback_timer = 90;
        }
    }
}

// Z backs out of action menus. Do not cancel a rhythm round mid-note.
if (keyboard_check_pressed(ord("Z")) && (battle_state == "ATTACK_MENU" || battle_state == "MAGIC_MENU")) {
    layer_set_visible("UI_Attack_Menu", false);
    instance_deactivate_layer("UI_Attack_Menu");
    layer_set_visible("UI_Magic_Menu", false);
    instance_deactivate_layer("UI_Magic_Menu");
    layer_set_visible("UI_Main_Menu", true);
    instance_activate_layer("UI_Main_Menu");
    battle_state = "MAIN_MENU";
}
