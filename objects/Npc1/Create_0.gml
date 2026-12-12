/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 3310300F
/// @DnDInput : 8
/// @DnDArgument : "expr" ""Help me, dear soul.""
/// @DnDArgument : "expr_1" ""Those damned souls sought after I, take down the seven sins- the fate is in your hands...""
/// @DnDArgument : "expr_2" ""What will you do?""
/// @DnDArgument : "expr_3" "3"
/// @DnDArgument : "expr_4" "Angel_Guardian_NPC_Por"
/// @DnDArgument : "expr_5" ""Guardian Angel""
/// @DnDArgument : "expr_6" "angel"
/// @DnDArgument : "expr_7" "1.0"
/// @DnDArgument : "var" "text_1"
/// @DnDArgument : "var_1" "text_2"
/// @DnDArgument : "var_2" "text_3"
/// @DnDArgument : "var_3" "total_pages"
/// @DnDArgument : "var_4" "portrait"
/// @DnDArgument : "var_5" "npc_name"
/// @DnDArgument : "var_6" "voice_sound"
/// @DnDArgument : "var_7" "voice_pitch"
text_1 = "Help me, dear soul.";
text_2 = "Those damned souls sought after I, take down the seven sins- the fate is in your hands...";
text_3 = "What will you do?";
total_pages = 3;
portrait = Angel_Guardian_NPC_Por;
npc_name = "Guardian Angel";
voice_sound = angel;
voice_pitch = 1.0;

/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 1D7A60C1
/// @DnDArgument : "code" "// Guardian Angel dialogue choices. Edit these words, replies, and event names here.$(13_10)dialogue_question = "What will you do?";$(13_10)dialogue_words = ["Fight", "Leave"];$(13_10)dialogue_replies = ["The fight is about to begin.", "Goodbye, dear soul."];$(13_10)dialogue_events = ["guardian_fight", "guardian_leave"];$(13_10)dialogue_last_answer = "";$(13_10)dialogue_last_event = "";$(13_10)"
// Guardian Angel dialogue choices. Edit these words, replies, and event names here.
dialogue_question = "What will you do?";
dialogue_words = ["Fight", "Leave"];
dialogue_replies = ["The fight is about to begin.", "Goodbye, dear soul."];
dialogue_events = ["guardian_fight", "guardian_leave"];
dialogue_last_answer = "";
dialogue_last_event = "";
