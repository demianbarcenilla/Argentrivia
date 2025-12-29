#macro TARGET 0
randomize();

enum STATE
{
	title,
	menu,
	game,
	card,
	finish
};
state = STATE.title;

coinTimer = .2;
question_list();
game_struct();

cardFrame = 5;

t = 0;
titleDisplace = 0;
flash = 0;
flash2 = 0;

goto_game = false;

audio_group_load(ag_mus);
audio_group_load(ag_sound);

ini_open("data.ini")
sound = ini_read_real("OPTIONS", "sound", 1);
music = ini_read_real("OPTIONS", "music", 1);

global.music = musNone;

current_pool = []
switch_pool(true);
switch_question();
switch_answer_order();

arr_prize[0] = 10000;
arr_prize[1] = 50000;
arr_prize[2] = 100000;
arr_prize[3] = 500000;
arr_prize[4] = 100000;

arr_title[0] = "Duplicador"
arr_title[1] = "Cronómetro"
arr_title[2] = "Más respuestas"

arr_desc[0] = "Duplica tus puntos en la siguiente pregunta"
arr_desc[1] = "15 segundos para contestar, Duplica tus puntos"
arr_desc[2] = "Añade dos respuestas trampa adicionales. Triplica tus puntos"

chatValue = "¡Bienvenidos a ARGENTRIVIA! Si querés una cartita para hacerlo más dificil, dale click. Cuando hayas terminado, dale directamente a siguiente para ver la pregunta"

arr_chat[0, 0] = "Incorrecto. Te ofrecería una carta, pero viendo tu situación mejor no."
arr_chat[0, 1] = "PÉSIMO. ¿Querés complicartela más con alguna carta? Sacatela de encima, capaz a la siguiente te va mejor"
arr_chat[0, 2] = "¿Cómo no te la vas a saber? Te ofrezco elegir cartas, por cortesía. Pero por si acaso no te lo recomiendo"
arr_chat[0, 3] = "Mirá que la puse fácil, pero bueno. ¿Querés perder más rápido con alguna cartita? Recordá que solo podés usarlas una vez"

arr_chat[1, 0] = "¡Es correcto! Te ofrecería una carta pero ya te las gastaste todas"
arr_chat[1, 1] = "¡Muy bien la respuesta! Si querés hacerlo un poquito más difícil, elegí una carta. Recordá que podés usar más de una a la vez"
arr_chat[1, 2] = "Esa era fácil. ¿Querés una cartita para complicarlo un poco más? ¿O várias?"
arr_chat[1, 3] = "¡Corrrrectou! ¿Querés alguna carta para hacerlo más difícil? Recordá que solo podés usarlas una vez"