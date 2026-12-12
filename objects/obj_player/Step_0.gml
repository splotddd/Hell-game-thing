/// @DnDAction : YoYo Games.Instances.If_Instance_Exists
/// @DnDVersion : 1
/// @DnDHash : 6546FD81
/// @DnDArgument : "obj" "obj_textbox"
/// @DnDSaveInfo : "obj" "obj_textbox"
var l6546FD81_0 = false;l6546FD81_0 = instance_exists(obj_textbox);if(l6546FD81_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 387F3E2E
	/// @DnDParent : 6546FD81
	/// @DnDArgument : "expr" "false"
	/// @DnDArgument : "var" "is_walking"
	is_walking = false;

	/// @DnDAction : YoYo Games.Common.Exit_Event
	/// @DnDVersion : 1
	/// @DnDHash : 1E52B4A6
	/// @DnDParent : 6546FD81
	exit;}

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 5D3CF1D8
/// @DnDInput : 3
/// @DnDArgument : "expr" "false"
/// @DnDArgument : "var" "is_walking"
/// @DnDArgument : "var_1" "move_x"
/// @DnDArgument : "var_2" "move_y"
is_walking = false;
move_x = 0;
move_y = 0;

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 56A939E9
/// @DnDArgument : "key" "ord("S")"
var l56A939E9_0;l56A939E9_0 = keyboard_check(ord("S"));if (l56A939E9_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 6B97925B
	/// @DnDParent : 56A939E9
	/// @DnDArgument : "expr" "2"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_y"
	move_y += 2;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 24B781AD
	/// @DnDParent : 56A939E9
	/// @DnDArgument : "expr" "true"
	/// @DnDArgument : "var" "is_walking"
	is_walking = true;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 4396E61B
/// @DnDArgument : "key" "ord("W")"
var l4396E61B_0;l4396E61B_0 = keyboard_check(ord("W"));if (l4396E61B_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 1DCD00B7
	/// @DnDParent : 4396E61B
	/// @DnDArgument : "expr" "-2"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_y"
	move_y += -2;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 51B0E426
	/// @DnDParent : 4396E61B
	/// @DnDArgument : "expr" "true"
	/// @DnDArgument : "var" "is_walking"
	is_walking = true;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 2CDCD30A
/// @DnDArgument : "key" "ord("A")"
var l2CDCD30A_0;l2CDCD30A_0 = keyboard_check(ord("A"));if (l2CDCD30A_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 1A32B8CD
	/// @DnDParent : 2CDCD30A
	/// @DnDArgument : "expr" "-2"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_x"
	move_x += -2;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 1B1B10C0
	/// @DnDParent : 2CDCD30A
	/// @DnDArgument : "expr" "true"
	/// @DnDArgument : "var" "is_walking"
	is_walking = true;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 0A80F0E6
/// @DnDArgument : "key" "ord("D")"
var l0A80F0E6_0;l0A80F0E6_0 = keyboard_check(ord("D"));if (l0A80F0E6_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 78C0EB75
	/// @DnDParent : 0A80F0E6
	/// @DnDArgument : "expr" "2"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_x"
	move_x += 2;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 41D97F77
	/// @DnDParent : 0A80F0E6
	/// @DnDArgument : "expr" "true"
	/// @DnDArgument : "var" "is_walking"
	is_walking = true;}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 3DD540AB
/// @DnDArgument : "var" "is_walking"
/// @DnDArgument : "value" "true"
if(is_walking == true){	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
	/// @DnDVersion : 1
	/// @DnDHash : 60798AB1
	/// @DnDParent : 3DD540AB
	/// @DnDArgument : "key" "ord("S")"
	var l60798AB1_0;l60798AB1_0 = keyboard_check(ord("S"));if (l60798AB1_0){	/// @DnDAction : YoYo Games.Instances.Set_Sprite
		/// @DnDVersion : 1
		/// @DnDHash : 38022C10
		/// @DnDParent : 60798AB1
		/// @DnDArgument : "imageind" "image_index"
		/// @DnDArgument : "spriteind" "spr_player_walk_forward"
		/// @DnDSaveInfo : "spriteind" "spr_player_walk_forward"
		sprite_index = spr_player_walk_forward;
		image_index = image_index;}

	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
	/// @DnDVersion : 1
	/// @DnDHash : 557E9A06
	/// @DnDParent : 3DD540AB
	/// @DnDArgument : "key" "ord("W")"
	var l557E9A06_0;l557E9A06_0 = keyboard_check(ord("W"));if (l557E9A06_0){	/// @DnDAction : YoYo Games.Instances.Set_Sprite
		/// @DnDVersion : 1
		/// @DnDHash : 7BC0D6CC
		/// @DnDParent : 557E9A06
		/// @DnDArgument : "imageind" "image_index"
		/// @DnDArgument : "spriteind" "spr_player_walk_backward"
		/// @DnDSaveInfo : "spriteind" "spr_player_walk_backward"
		sprite_index = spr_player_walk_backward;
		image_index = image_index;}

	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
	/// @DnDVersion : 1
	/// @DnDHash : 32F8D57F
	/// @DnDParent : 3DD540AB
	/// @DnDArgument : "key" "ord("A")"
	var l32F8D57F_0;l32F8D57F_0 = keyboard_check(ord("A"));if (l32F8D57F_0){	/// @DnDAction : YoYo Games.Instances.Set_Sprite
		/// @DnDVersion : 1
		/// @DnDHash : 7931054E
		/// @DnDParent : 32F8D57F
		/// @DnDArgument : "imageind" "image_index"
		/// @DnDArgument : "spriteind" "spr_player_walk_left"
		/// @DnDSaveInfo : "spriteind" "spr_player_walk_left"
		sprite_index = spr_player_walk_left;
		image_index = image_index;}

	/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
	/// @DnDVersion : 1
	/// @DnDHash : 4404B1DE
	/// @DnDParent : 3DD540AB
	/// @DnDArgument : "key" "ord("D")"
	var l4404B1DE_0;l4404B1DE_0 = keyboard_check(ord("D"));if (l4404B1DE_0){	/// @DnDAction : YoYo Games.Instances.Set_Sprite
		/// @DnDVersion : 1
		/// @DnDHash : 5420B1CA
		/// @DnDParent : 4404B1DE
		/// @DnDArgument : "imageind" "image_index"
		/// @DnDArgument : "spriteind" "spr_player_walk_right"
		/// @DnDSaveInfo : "spriteind" "spr_player_walk_right"
		sprite_index = spr_player_walk_right;
		image_index = image_index;}}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 66A7FEE5
else{	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 69F47DE5
	/// @DnDParent : 66A7FEE5
	/// @DnDArgument : "var" "sprite_index"
	/// @DnDArgument : "value" "spr_player_walk_forward"
	if(sprite_index == spr_player_walk_forward){	/// @DnDAction : YoYo Games.Instances.Set_Sprite
		/// @DnDVersion : 1
		/// @DnDHash : 0DC7DC08
		/// @DnDParent : 69F47DE5
		/// @DnDArgument : "spriteind" "spr_player_idle_forward"
		/// @DnDSaveInfo : "spriteind" "spr_player_idle_forward"
		sprite_index = spr_player_idle_forward;
		image_index = 0;}

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 137FF426
	/// @DnDParent : 66A7FEE5
	/// @DnDArgument : "var" "sprite_index"
	/// @DnDArgument : "value" "spr_player_walk_backward"
	if(sprite_index == spr_player_walk_backward){	/// @DnDAction : YoYo Games.Instances.Set_Sprite
		/// @DnDVersion : 1
		/// @DnDHash : 7AA8D772
		/// @DnDParent : 137FF426
		/// @DnDArgument : "spriteind" "spr_player_idle_backward"
		/// @DnDSaveInfo : "spriteind" "spr_player_idle_backward"
		sprite_index = spr_player_idle_backward;
		image_index = 0;}

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 6E7C2A03
	/// @DnDParent : 66A7FEE5
	/// @DnDArgument : "var" "sprite_index"
	/// @DnDArgument : "value" "spr_player_walk_left"
	if(sprite_index == spr_player_walk_left){	/// @DnDAction : YoYo Games.Instances.Set_Sprite
		/// @DnDVersion : 1
		/// @DnDHash : 34EF85FA
		/// @DnDParent : 6E7C2A03
		/// @DnDArgument : "spriteind" "spr_player_idle_left"
		/// @DnDSaveInfo : "spriteind" "spr_player_idle_left"
		sprite_index = spr_player_idle_left;
		image_index = 0;}

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 4DF3428C
	/// @DnDParent : 66A7FEE5
	/// @DnDArgument : "var" "sprite_index"
	/// @DnDArgument : "value" "spr_player_walk_right"
	if(sprite_index == spr_player_walk_right){	/// @DnDAction : YoYo Games.Instances.Set_Sprite
		/// @DnDVersion : 1
		/// @DnDHash : 51F0383F
		/// @DnDParent : 4DF3428C
		/// @DnDArgument : "spriteind" "spr_player_idle_right"
		/// @DnDSaveInfo : "spriteind" "spr_player_idle_right"
		sprite_index = spr_player_idle_right;
		image_index = 0;}}

/// @DnDAction : YoYo Games.Common.If_Expression
/// @DnDVersion : 1
/// @DnDHash : 4502E039
/// @DnDArgument : "expr" "move_x != 0 && move_y != 0"
if(move_x != 0 && move_y != 0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 39548F28
	/// @DnDParent : 4502E039
	/// @DnDArgument : "expr" "sign(move_x) * 1"
	/// @DnDArgument : "var" "move_x"
	move_x = sign(move_x) * 1;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 373C546E
	/// @DnDParent : 4502E039
	/// @DnDArgument : "expr" "sign(move_y) * 1"
	/// @DnDArgument : "var" "move_y"
	move_y = sign(move_y) * 1;}

/// @DnDAction : YoYo Games.Movement.move_and_collide
/// @DnDVersion : 1
/// @DnDHash : 204BDD76
/// @DnDArgument : "xvel" "move_x"
/// @DnDArgument : "yvel" "move_y"
/// @DnDArgument : "maxxmove" "2"
/// @DnDArgument : "maxymove" "2"
/// @DnDArgument : "object" "wall_tilemap, obj_solid"
move_and_collide(move_x, move_y, [wall_tilemap, obj_solid],4,0,0,2,2);

/// @DnDAction : YoYo Games.Movement.move_and_collide
/// @DnDVersion : 1
/// @DnDHash : 63E18EE7
/// @DnDArgument : "maxxmove" "2"
/// @DnDArgument : "maxymove" "2"
/// @DnDArgument : "object" "Heaven_Portal"
/// @DnDSaveInfo : "object" "Heaven_Portal"
move_and_collide(0, 0, [Heaven_Portal],4,0,0,2,2);

/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 3373278C
/// @DnDArgument : "var" "tile_id"
/// @DnDArgument : "value" "tilemap_get_at_pixel(warp_map, x, y)"
var tile_id = tilemap_get_at_pixel(warp_map, x, y);

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 1916A446
/// @DnDArgument : "var" "tile_id"
/// @DnDArgument : "value" "1"
if(tile_id == 1){	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 39521829
	/// @DnDParent : 1916A446
	/// @DnDArgument : "value" "736"
	/// @DnDArgument : "var" "target_x"
	global.target_x = 736;

	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 738C0FF8
	/// @DnDParent : 1916A446
	/// @DnDArgument : "value" "864"
	/// @DnDArgument : "var" "target_y"
	global.target_y = 864;

	/// @DnDAction : YoYo Games.Common.Execute_Code
	/// @DnDVersion : 1
	/// @DnDHash : 00C2D78F
	/// @DnDParent : 1916A446
	/// @DnDArgument : "code" "if (Fade_room_effect.fade_state == 0) {$(13_10)    Fade_room_effect.target_room = Purg_entrance;$(13_10)    Fade_room_effect.fade_state = 1;$(13_10)}$(13_10)"
	if (Fade_room_effect.fade_state == 0) {
	    Fade_room_effect.target_room = Purg_entrance;
	    Fade_room_effect.fade_state = 1;
	}}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 38730C18
/// @DnDArgument : "var" "tile_id"
/// @DnDArgument : "value" "2"
if(tile_id == 2){	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 22262691
	/// @DnDParent : 38730C18
	/// @DnDArgument : "value" "295"
	/// @DnDArgument : "var" "target_x"
	global.target_x = 295;

	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 4C8FDFC7
	/// @DnDParent : 38730C18
	/// @DnDArgument : "value" "155"
	/// @DnDArgument : "var" "target_y"
	global.target_y = 155;

	/// @DnDAction : YoYo Games.Common.Execute_Code
	/// @DnDVersion : 1
	/// @DnDHash : 1F3760E8
	/// @DnDParent : 38730C18
	/// @DnDArgument : "code" "if (Fade_room_effect.fade_state == 0) {$(13_10)    Fade_room_effect.target_room = Room1;$(13_10)    Fade_room_effect.fade_state = 1;$(13_10)}$(13_10)"
	if (Fade_room_effect.fade_state == 0) {
	    Fade_room_effect.target_room = Room1;
	    Fade_room_effect.fade_state = 1;
	}}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 4995AB23
/// @DnDArgument : "var" "tile_id"
/// @DnDArgument : "value" "3"
if(tile_id == 3){	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 5B08C604
	/// @DnDParent : 4995AB23
	/// @DnDArgument : "value" "64"
	/// @DnDArgument : "var" "target_x"
	global.target_x = 64;

	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 72C8EB84
	/// @DnDParent : 4995AB23
	/// @DnDArgument : "value" "174"
	/// @DnDArgument : "var" "target_y"
	global.target_y = 174;

	/// @DnDAction : YoYo Games.Common.Execute_Code
	/// @DnDVersion : 1
	/// @DnDHash : 53C50CAF
	/// @DnDParent : 4995AB23
	/// @DnDArgument : "code" "if (Fade_room_effect.fade_state == 0) {$(13_10)    Fade_room_effect.target_room = Secret_Item1;$(13_10)    Fade_room_effect.fade_state = 1;$(13_10)}$(13_10)"
	if (Fade_room_effect.fade_state == 0) {
	    Fade_room_effect.target_room = Secret_Item1;
	    Fade_room_effect.fade_state = 1;
	}}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Pressed
/// @DnDVersion : 1
/// @DnDHash : 7CCD7DB3
/// @DnDArgument : "key" "vk_enter"
var l7CCD7DB3_0;l7CCD7DB3_0 = keyboard_check_pressed(vk_enter);if (l7CCD7DB3_0){	/// @DnDAction : YoYo Games.Collisions.If_Collision_Shape
	/// @DnDVersion : 1.1
	/// @DnDHash : 22A62BC5
	/// @DnDParent : 7CCD7DB3
	/// @DnDArgument : "x1" "-48"
	/// @DnDArgument : "x1_relative" "1"
	/// @DnDArgument : "y1" "-48"
	/// @DnDArgument : "y1_relative" "1"
	/// @DnDArgument : "x2" "48"
	/// @DnDArgument : "x2_relative" "1"
	/// @DnDArgument : "y2" "48"
	/// @DnDArgument : "y2_relative" "1"
	/// @DnDArgument : "target" "near_npc"
	/// @DnDArgument : "target_temp" "1"
	/// @DnDArgument : "obj" "obj_interactable"
	/// @DnDArgument : "shape" "2"
	/// @DnDSaveInfo : "obj" "obj_interactable"
	var l22A62BC5_0 = collision_ellipse(x + -48, y + -48, x + 48, y + 48, [obj_interactable], true, 1);
	var near_npc = l22A62BC5_0;if((l22A62BC5_0)){	/// @DnDAction : YoYo Games.Instances.Create_Instance
		/// @DnDVersion : 1
		/// @DnDHash : 0A19AFD8
		/// @DnDParent : 22A62BC5
		/// @DnDArgument : "var" "new_box"
		/// @DnDArgument : "objectid" "obj_textbox"
		/// @DnDArgument : "layer" ""Dialog""
		/// @DnDSaveInfo : "objectid" "obj_textbox"
		new_box = instance_create_layer(0, 0, "Dialog", obj_textbox);
	
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 2292288A
		/// @DnDInput : 8
		/// @DnDApplyTo : {obj_textbox}
		/// @DnDParent : 22A62BC5
		/// @DnDArgument : "expr" "near_npc.text_1"
		/// @DnDArgument : "expr_1" "near_npc.text_2"
		/// @DnDArgument : "expr_2" "near_npc.text_3"
		/// @DnDArgument : "expr_3" "near_npc.total_pages"
		/// @DnDArgument : "expr_4" "near_npc.portrait"
		/// @DnDArgument : "expr_5" "near_npc.npc_name"
		/// @DnDArgument : "expr_6" "near_npc.voice_sound"
		/// @DnDArgument : "expr_7" "near_npc.voice_pitch"
		/// @DnDArgument : "var" "page_1"
		/// @DnDArgument : "var_1" "page_2"
		/// @DnDArgument : "var_2" "page_3"
		/// @DnDArgument : "var_3" "max_pages"
		/// @DnDArgument : "var_4" "portrait"
		/// @DnDArgument : "var_5" "npc_name"
		/// @DnDArgument : "var_6" "voice_sound"
		/// @DnDArgument : "var_7" "voice_pitch"
		with(obj_textbox) {
		page_1 = near_npc.text_1;
		page_2 = near_npc.text_2;
		page_3 = near_npc.text_3;
		max_pages = near_npc.total_pages;
		portrait = near_npc.portrait;
		npc_name = near_npc.npc_name;
		voice_sound = near_npc.voice_sound;
		voice_pitch = near_npc.voice_pitch;
		/// @DnDAction : YoYo Games.Common.Execute_Code
		/// @DnDVersion : 1
		/// @DnDHash : 3E7A2C91
		/// @DnDArgument : "code" "if (variable_instance_exists(near_npc, "dialogue_words")) {$(13_10)    dialogue_question = near_npc.dialogue_question;$(13_10)    dialogue_words = near_npc.dialogue_words;$(13_10)    dialogue_replies = near_npc.dialogue_replies;$(13_10)    dialogue_events = near_npc.dialogue_events;$(13_10)    dialogue_mode = (array_length(dialogue_words) > 0) ? "INTRO" : "TEXT";$(13_10)    dialogue_source = near_npc;$(13_10)}$(13_10)"
		if (variable_instance_exists(near_npc, "dialogue_words")) {
			dialogue_question = near_npc.dialogue_question;
			dialogue_words = near_npc.dialogue_words;
			dialogue_replies = near_npc.dialogue_replies;
			dialogue_events = near_npc.dialogue_events;
			dialogue_mode = (array_length(dialogue_words) > 0) ? "INTRO" : "TEXT";
			dialogue_source = near_npc;
		}
		
		}}}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 5CCE1E60
/// @DnDArgument : "var" "tile_id"
/// @DnDArgument : "value" "5"
if(tile_id == 5){	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 0B85E639
	/// @DnDParent : 5CCE1E60
	/// @DnDArgument : "value" "520"
	/// @DnDArgument : "var" "target_x"
	global.target_x = 520;

	/// @DnDAction : YoYo Games.Common.Set_Global
	/// @DnDVersion : 1
	/// @DnDHash : 4FD5F4F8
	/// @DnDParent : 5CCE1E60
	/// @DnDArgument : "value" "230"
	/// @DnDArgument : "var" "target_y"
	global.target_y = 230;

	/// @DnDAction : YoYo Games.Common.Execute_Code
	/// @DnDVersion : 1
	/// @DnDHash : 1C2EEF8E
	/// @DnDParent : 5CCE1E60
	/// @DnDArgument : "code" "if (Fade_room_effect.fade_state == 0) {$(13_10)    Fade_room_effect.target_room = Purg_entrance;$(13_10)    Fade_room_effect.fade_state = 1;$(13_10)}$(13_10)"
	if (Fade_room_effect.fade_state == 0) {
	    Fade_room_effect.target_room = Purg_entrance;
	    Fade_room_effect.fade_state = 1;
	}}
