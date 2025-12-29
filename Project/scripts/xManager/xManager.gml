#region Draw
function state_questions_draw()
{
	var _pool = current_pool
	
	oBG.sub = 0;
	
	//Draw Map
	var _margin = (16*7) // 7 tiles, will center the map
	for(i = 0; i < 16; i++)
	{
		var _spr = i == 15 ? sPeso : sCent
		var _q = game.progress - 1;
		var _sub = i < _q ? 2 : 1;
		if(_q == i){_sub = 0};
		var _individual_displace = 360/16*i;
		var _sin = sin((t+_individual_displace)/32)*1;
	
		var _shadow_dis = 2;
		draw_sprite_ext(_spr, _sub, _margin+(16*i) +_shadow_dis, 16 +_sin +_shadow_dis, 1, 1, 0, c_black, 1);
	
		draw_sprite(_spr, _sub, _margin+(16*i), 16 +_sin);
	
		if(_sub == 0)
		{
			draw_sprite(sMapArrow, _sub, _margin+(16*i), _sin);
		};
	};

	//Text
	var _height = room_height/2-48
	var _rect_height = 16
	draw_set_color(c_black);
	draw_set_alpha(.4);
	draw_rectangle(0, _height-_rect_height, room_width, _height+_rect_height, false);
	draw_set_alpha(1);

	draw_set_font(fGeneral);
	draw_set_color(c_white);
	draw_set_valign(fa_middle);
	draw_set_halign(fa_center);

	var _head = _pool[game.cur_question].head;
	_head = "¿" + _head + "?"

	draw_text_ext_transformed(room_width/2, _height, _head, 12, room_width-8, 1, 1, 0);

	var _hittinAnswer = -1;

	for(i = 0; i < game.answers; i++)
	{
		var _dis = 24;
		_height = (room_height/2-16) + _dis*i;
		_rect_height = 12;
	
		var _color = (game.ans_selected == i) ? [ 1 , c_white ] : [ 0, c_gray ];
		var _correct = answer_order[i] == (_pool[game.cur_question].answer[0]);
		var _scale = (game.ans_chosen == i) ? game.button_scale : 1;
		var _angle = (game.ans_chosen == i) ? game.button_angle : 0;
	
		if(game.ans_chosen != -1) and (game.out_timer <= 2)
		{
			if(_correct)
			{
				_color = [3, c_white];
			
				if(game.ans_chosen == i)
				{
					game.question_win = true;
				};
			}
		
			else if(game.ans_chosen == i)
			{
				_color = [2, c_white];
			};
		}
		var _ans = answer_order[i];
		_ans = _ans;

		var _button_width = sprite_get_width(sButton);
		var _text_width = string_width(_ans) + 7;
		var _w = (_text_width/_button_width);
		draw_sprite_ext(sButton, _color[0], room_width/2 +2, _height +2, _w +(_scale-1), _scale, _angle, c_black, 1);
		draw_sprite_ext(sButton, _color[0], room_width/2, _height, _w+(_scale-1), _scale, _angle, c_white, 1);
	
		draw_set_font(fGeneral);
		draw_set_color(_color[1]);
		draw_set_valign(fa_middle);
		draw_set_halign(fa_center);
	
		draw_text_transformed(room_width/2, _height, _ans, _scale, _scale, -_angle);
	
	
		var _px_width = _w*_button_width/2;
	
		if(mouse_area(room_width/2-_px_width, _height-_rect_height, room_width/2+_px_width, _height+_rect_height))
		{
			_hittinAnswer = i;
		};
	};

	if(game.ans_chosen = -1)
	{
		if(game.ans_selected != _hittinAnswer)
		{
			audio_play_sound(sndHover, 0, false, 1, 0, random_range(.7, 1.3))
		};

		game.ans_selected = _hittinAnswer;
	};

	var _dis2 = 4;

	//Draw Difficulty
	draw_sprite(sDifficulty, game.difficulty, room_width-16, 16- _dis2);

	var _y = 30;
	var _x = (16*7)/2;
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);

	var _progress = [room_width-46, 32-_dis2];

	draw_set_color(c_black);
	draw_text(_progress[0]+1, _progress[1], string(clamp(game.progress, 1, 16)) + "/16");
	draw_text(_progress[0]-1, _progress[1], string(clamp(game.progress, 1, 16)) + "/16");
	draw_text(_progress[0], _progress[1]+1, string(clamp(game.progress, 1, 16)) + "/16");
	draw_text(_progress[0], _progress[1]-1, string(clamp(game.progress, 1, 16)) + "/16");
	draw_text(_progress[0], _progress[1]+2, string(clamp(game.progress, 1, 16)) + "/16");

	draw_set_color(c_white);
	draw_text(_progress[0], _progress[1], string(clamp(game.progress, 1, 16)) + "/16");

	//Draw Prize
	draw_sprite(sPrize, 0, _x, _y-8);
	draw_set_valign(fa_middle);
	draw_set_halign(fa_center);
	
	game.prize_display = lerp(game.prize_display, game.prize, .2);
	
	var _p = string(round(game.prize_display))
	
	draw_set_color(c_black);
	draw_text(_x +1, _y, _p + "$");
	draw_text(_x -1, _y, _p + "$");
	draw_text(_x, _y +1, _p + "$");
	draw_text(_x, _y -1, _p + "$");
	draw_text(_x, _y +2, _p + "$");

	draw_set_color(c_yellow);
	draw_text(_x, _y, _p + "$");
	
	//Draw Hearts
	for(i = 0; i < game.hp; i++)
	{
		draw_sprite_ext(sHeart, 0, 128 +(20*i) -16+4, 46+4, 1, 1, 0, c_black, 1)
		draw_sprite(sHeart, 0, 128 +(20*i) -16, 46)
	};
	
	//Draw Cards
	for(i = 0; i < 3; i++)
	{
		var _width = sprite_get_width(sCards);
		var _height = sprite_get_height(sCards);
		var _sep = 4;
		var _totalSpan = (_width*3 +_sep*2)/2
		var _margin = room_width/2 -_totalSpan +64+16;
		var _shadow2 = 4;
		var _x =  _margin + ((_width+_sep)*i);
		var _y = room_height/2-(_height/2) -64;
		var _hovered = mouse_area(_x, _y, _x+_width, _y+_height);
		
		var _selected = game.card[i]
		
		if(game.card[i]) and (cardFrame <= 0)
		{
			draw_sprite_ext(sCardsChosen, i,_x +_shadow2, _y +_shadow2, 1, 1, 0, c_black, 1);
			draw_sprite(sCardsChosen, i, _x, _y)
			
			if(i = 1)
			{
				var _str = game.ans_chosen == -1 ? string(floor(game.timer)) : "-"
				draw_set_color(c_red);
				draw_text(_x+16 +1, _y+8, _str);
				
				draw_set_color(c_white);
				draw_text(_x+16 +1, _y+8-1, _str);
			};
		};
	};
}

function state_title_draw()
{
	var angle = sin(t/32)*2;
	oBG.sub = 1;
	draw_sprite_ext(sTitle, 0, room_width/2, room_height/2 -titleDisplace, 1, 1, angle, c_white, 1);
	
	ini_open("data.ini");
		var  _best = ini_read_real("PRIZE", "best", 0);
		if(_best > 0)
		{
			draw_set_color(c_white);
			draw_set_halign(fa_center);
			draw_set_valign(fa_middle);
			draw_set_font(fGeneral);
			
			draw_text(room_width/2, room_height-16, "MEJOR PUNTUACIÓN: " + string(_best) + "$")
		};
	ini_close();
};

function state_menu_draw()
{
	
};

function state_card_draw()
{
	switch(game.playing_state)
	{
		case -1:
			state_card_lost();
		break;
		
		case 1:
			state_card_win();
		break;
		
		default:
			state_card_normal();
		break;
	};
};

function state_card_normal()
{
	oBG.sub = 0;
	var _dis = 16;
	var _shadow = 4;
	draw_sprite_ext(sPresentador, _shadow, _dis+_shadow, room_height, 1, 1, 0, c_black, 1);
	draw_sprite(sPresentador, 0, _dis, room_height);
	
	cardFrame --;
	
	for(i = 0; i < 3; i++)
	{
		var _width = sprite_get_width(sCards);
		var _height = sprite_get_height(sCards);
		var _sep = 16;
		var _totalSpan = (_width*3 +_sep*2)/2
		var _margin = room_width/2 -_totalSpan;
		var _shadow2 = 4;
		var _x =  _margin + ((_width+_sep)*i);
		var _y = room_height/2-(_height/2)
		var _hovered = mouse_area(_x, _y, _x+_width, _y+_height);
		
		var _selected = game.card[i]
		var _spr = (_hovered or _selected) ? sCardsSelected : sCards;
		
		if(game.card_used[i])
		{
			draw_sprite(sCardsUsed, i, _x, _y);
		};
		
		if(!game.card_used[i]) and (cardFrame <= 0)
		{
			draw_sprite_ext(_spr, i,_x +_shadow2, _y +_shadow, 1, 1, 0, c_black, 1);
			draw_sprite(_spr, i, _x, _y)
			
			if(_hovered)
			{
				var _w = room_width/2;
				var _h = room_height-64
				
				draw_set_color(c_black);
				draw_set_alpha(.5);
				draw_rectangle(-1, _h-8, room_width+1, _h+16, false)
				draw_set_alpha(1);
				draw_set_valign(fa_top);
				
				var _length = room_width-4
				draw_set_color(c_black);
				draw_text_ext(_w, _h-8 +1, arr_title[i], 8, _length);
				draw_text_ext(_w, _h-8 -1, arr_title[i], 8, _length);
				draw_text_ext(_w, _h-8 +2, arr_title[i], 8, _length);
				draw_text_ext(_w +1, _h-8, arr_title[i], 8, _length);
				draw_text_ext(_w -1, _h-8, arr_title[i], 8, _length);
				
				draw_set_color(#7CC0FF);
				draw_text_ext(_w, _h-8, arr_title[i], 8, _length);
				
				draw_set_color(c_black)
				draw_text_ext(_w, _h +1, arr_desc[i], 8, _length);
				draw_text_ext(_w, _h -1, arr_desc[i], 8, _length);
				draw_text_ext(_w, _h +2, arr_desc[i], 8, _length);
				draw_text_ext(_w -1, _h, arr_desc[i], 8, _length);
				draw_text_ext(_w +1, _h, arr_desc[i], 8, _length);
				
				draw_set_color(c_white);
				draw_text_ext(_w, _h, arr_desc[i], 8, _length);
				
				if(mouse_check_button_pressed(mb_left))
				{
					audio_play_sound(sndHover, 0, false, 1, 0, random_range(.7, 1.3))
					game.card[i] = game.card[i] ^ 1;
				};
			};
		};
	};
	
	//Draw NEXT Button
	draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fGeneral);
	
	var _x = room_width/2
	var _y = room_height/2-48
	var _hoveredNext = mouse_area(_x-16, _y-8, _x+16, _y+8);
	
	draw_sprite_ext(sButton, _hoveredNext, _x +4, _y +4, 2, 1, 0, c_black, 1);
	draw_sprite_ext(sButton, _hoveredNext, _x, _y, 2, 1, 0, c_white, 1);
	draw_text(_x, _y, "Siguiente");
	
	if(_hoveredNext) and (mouse_check_button_pressed(mb_left))
	{
		goto_game = true;
	};
	
	if(goto_game)
	{
		flash += getDelta();
		
		if(flash >= 1)
		{
			state = STATE.game;
			goto_game = false;
			
			for(i = 0; i < 3; i++)
			{
				if(game.card[i] == true)
				{
					game.card_used[i] = game.card[i];
				};
			};
			
			if(game.card[2])
			{
				game.answers = 6;
				switch_answer_order();
			}
		};
	}
	
	else
	{
		flash -= getDelta();
	}
	
	flash = clamp(flash, 0, 1);
	
	draw_set_valign(fa_top);
	draw_text_ext(room_width/2, 4, chatValue, 8, room_width-4);
};

function state_card_win()
{
	spawn_coin();
	
	draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fGeneral);
	
	var _dis = 16;
	var _shadow = 4;
	draw_sprite_ext(sPresentador, _shadow, _dis+_shadow, room_height, 1, 1, 0, c_black, 1);
	draw_sprite(sPresentador, 0, _dis, room_height);
	
	flash -= getDelta();
	
	var _value = "ALFAJORES"
	var _str = "¡FELICIDADES! GANASTE LO SUFICIENTE PARA PAGAR... "
	var _sub = 0;
	if(game.prize > 0)
	{
		_value = "ALFAJORES";
		_sub = 0;
	};
	
	if(game.prize >= 15000)
	{
		_value = "UNA PIZZA DE MUZZA"
		_sub = 1;
	};
	
	if(game.prize >= 20000)
	{
		_value = "VARIOS KILOS DE PAPA"
		_sub = 2;
	};
	
	if(game.prize >= 50000)
	{
		_value = "EL GAS"
		_sub = 3;
	};
	
	if(game.prize >= 100000)
	{
		_value = "LA LUZ"
		_sub = 4;
	};
	
	if(game.prize >= 500000)
	{
		_value = "UN MES DE ALQUILER EN PALERMO"
		_sub = 5;
	};
	
	if(game.prize >= 750)
	{
		_value = "MUCHAS CAFETERAS"
		_sub = 6;
	};
	
	if(game.prize > 1000000)
	{
		_value = "UNA COMPU MEDIO CHOTA"
		_sub = 7;
	};
	
	_str += "¡" + _value + "!";
	draw_set_valign(fa_top);
	draw_text_ext(room_width/2, 4, _str, 8, room_width-4);
	draw_set_color(c_yellow);
	draw_text_ext(room_width/2, 4+16, string(game.prize) +"$", 8, room_width-4);
	
	var _shade = 8;
	var _sin = sin(t/32)*5;
	draw_sprite_ext(sPrizes, _sub, room_width/2+_shade, room_height/2+_shade, 1, 1, _sin, c_black, 1);
	draw_sprite_ext(sPrizes, _sub, room_width/2, room_height/2, 1, 1, _sin, c_white, 1);
	
	ini_open("data.ini")
		var _best = ini_read_real("PRIZE", "best", 0)
		if(game.prize > _best)
		{
			ini_write_real("PRIZE", "best", game.prize)
		}
		ini_write_real("PRIZE", "last", game.prize)
	ini_close();
}

function state_card_lost()
{
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	draw_set_font(fGeneral);
	
	var _dis = 16;
	var _shadow = 4;
	draw_sprite_ext(sPresentador, _shadow, _dis+_shadow, room_height, 1, 1, 0, c_black, 1);
	draw_sprite(sPresentador, 0, _dis, room_height);
	
	flash -= getDelta();
	
	var _prize = game.prize;
	if(_prize < 10000){_prize = 10000}
	var _str = "¡Perdiste! Culpa de tu cipayismo absoluto, ahora debés " + string(_prize) + "$ al programa. Nada más argento que una buena deuda. Podés tocar el botón de abajo para reintentar. A mi me conviene"
	
	draw_set_color(c_black);
	draw_text_ext(room_width/2, 5, _str, 12, room_width-4);
	
	draw_set_color(c_white);
	draw_text_ext(room_width/2, 4, _str, 12, room_width-4);
	/*var _shade = 8;
	var _sin = sin(t/32)*5;
	draw_sprite_ext(sPrizes, _sub, room_width/2+_shade, room_height/2+_shade, 1, 1, _sin, c_black, 1);
	draw_sprite_ext(sPrizes, _sub, room_width/2, room_height/2, 1, 1, _sin, c_white, 1);*/
};
function state_finish_draw()
{

};
#endregion

#region Step
function state_title_step()
{
	spawn_coin();
	
	if(mouse_check_button_pressed(mb_left))
	{
		flash2 = 1;
		audio_play_sound(sndTitle, 0, false);
		
		state = STATE.card;
		
		instance_destroy(oCoin);
	};
};

function state_menu_step()
{
	oBG.sub = 0;
	
	if(flash2 <= 0) and (!audio_is_playing(sndTitle))
	{
		global.music = musNone;
	};
};

function state_questions_step()
{
	global.music = sndMusic;
	
	if(game.card[1])
	{
		if(game.timer = 30)
		{
			game.timer = 15
		};
		
		if(game.ans_chosen = -1)
		{
			game.timer -= getDelta();
		};
		
		if(game.timer < 0){game.timer = 0};
		
		if(game.timer <= 0)
		{
			game.can_choose = false;
			game.ans_chosen = 100;
			game.ans_selected = -1;
		};
	};
	
	//Click an answer
	if(game.ans_selected != -1) and (mouse_check_button_pressed(mb_left)) and (game.can_choose)
	{
		game.can_choose = false;
		game.ans_chosen = game.ans_selected;
		game.button_scale = 2;
		game.button_angle = 15;
		game.timer = 30;
		
		flash = 0;
		audio_play_sound(sndRoll, 0, false);
	};
	
	//Reveal Correct Answer + Transition
	if(game.ans_chosen != -1)
	{
		game.out_timer -= getDelta();

		if(game.out_timer <= 0)
		{
			flash += getDelta();
			
			var _hasCards = false
			for(i = 0; i < 3; i++)
			{
				if(game.card_used[i] == false)
				{
					_hasCards = true;
					break;
				}
			}
			var _chat = _hasCards ? irandom_range(1, 3) : 0;
			chatValue = arr_chat[game.question_win, _chat];
			
			if(flash >= 1)
			{
				new_question();
				state = STATE.card;
			}
		};
	
		if(game.out_timer <= 1.8) and (!game.played_sound)
		{
			game.played_sound = true;
			var _snd = game.question_win ? sndJingle : sndJingleLose;
			audio_stop_sound(sndRoll);
			audio_play_sound(_snd, 0, false);
		}
	
		game.button_scale = lerp(game.button_scale, 1, .1);
		game.button_angle = lerp(game.button_angle, 0, .1);
	}

	else
	{
		flash -= getDelta();
	}

	flash = clamp(flash, 0, 1)
};

function state_card_step()
{

};

function state_finish_step()
{

};

function option_buttons()
{
	var _x1 = room_width-16;
	var _x2 = room_width-48;
	var _y1 = room_height-16;
	var _x3 = room_width-32-48;
	
	var _hoveredReset = mouse_area(_x3-32, _y1-16, _x3, _y1)
	draw_sprite(sSound, sound, _x2, _y1);
	draw_sprite(sMusic, music, _x1, _y1);
	draw_sprite(sBack, _hoveredReset, _x3, _y1);
	
	if(mouse_area(_x2-32, _y1-16, _x2, _y1)) and (mouse_check_button_pressed(mb_left))
	{
		sound = sound == true ? false : true;
		ini_open("data.ini");
			ini_write_real("OPTIONS", "sound", sound);
		ini_close();
	}

	if(mouse_area(_x1-32, _y1-16, _x1, _y1)) and (mouse_check_button_pressed(mb_left))
	{
		music = music == true ? false : true;
		ini_open("data.ini");
			ini_write_real("OPTIONS", "music", music);
		ini_close();
	}
	
	if(_hoveredReset and (mouse_check_button_pressed(mb_left)))
	{
		game_restart();
	};
}

function draw_background(sub)
{
	//Draw Background
	for(i = 0; i < room_width; i++)
	{
		var _individual_displace = 12*room_width*i;
		var _sin = sin((bgt+_individual_displace)/32)*16;
		draw_sprite(sBG, sub, i, _sin);
	};
}
#endregion

function spawn_coin()
{
	coinTimer -= getDelta();
	if(coinTimer <= 0)
	{
		coinTimer = .2;
		instance_create_depth(irandom_range(0, room_width), -200, depth, oCoin)
	};
};