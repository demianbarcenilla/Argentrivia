//You know the drill
t++

switch(state)
{
	case STATE.title:
		state_title_step();
	break;
	
	case STATE.menu:
		state_menu_step();
	break;
	
	case STATE.game:
		state_questions_step();
	break;
	
	case STATE.card:
		state_card_step();
	break;
	
	case STATE.finish:
		state_finish_step();
	break;
}

audio_group_set_gain(ag_sound, sound, 10);
audio_group_set_gain(ag_mus, music, 10);

if(!audio_is_playing(global.music)) and (state != STATE.menu)
{
	audio_stop_all();
	audio_play_sound(global.music, 1, true);
};

if(game.hp <= 0)
{
	game.playing_state = -1
};

if(game.progress > 16)
{
	game.playing_state = 1
};