switch(state)
{
	case STATE.title:
		state_title_draw();
	break;
	
	case STATE.menu:
		state_menu_draw();
	break;
	
	case STATE.game:
		state_questions_draw();
	break;
	
	case STATE.card:
		state_card_draw();
	break;
	
	case STATE.finish:
		state_finish_draw();
	break;
}

draw_set_color(c_black);

draw_set_alpha(flash);
draw_rectangle(-1, -1, room_width+1, room_height+1, false);
draw_set_alpha(1);
	
draw_set_color(c_white);

flash2 -= getDelta();
draw_set_alpha(flash2);
draw_rectangle(-1, -1, room_width+1, room_height+1, false);
draw_set_alpha(1);

option_buttons();