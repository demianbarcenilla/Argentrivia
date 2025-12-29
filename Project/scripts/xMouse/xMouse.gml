// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function mouse_area(x1, y1, x2, y2)
{
	var _hor = (mouse_x > x1) and (mouse_x < x2);
	var _ver = (mouse_y > y1) and (mouse_y < y2);
	
	var _is_in_area = _hor and _ver;
	
	return _is_in_area;
}

function getDelta()
{
	var _time = delta_time/1000000;
	
	return _time;
};

function game_struct()
{
	game = {
		prize: 0,
		progress: 1,
		cur_question: 4,
		answers: 4,
		played_sound: false,
		
		hp: 3,
		
		can_choose: true,	
		out_timer: 4,
	
		ans_selected: -1,
		ans_chosen: -1,
		button_scale: 1,
		button_angle: 0,
		
		difficulty: 0,
		question_win: false,
		
		card: [false, false, false],
		card_used: [false, false, false],
		
		timer: 30,
		
		prize_display: 0,
		gamemode: 0,
		
		playing_state: 0 //1 win, -1 lost
	};
};