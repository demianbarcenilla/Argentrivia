// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function question(q, ans, diff, tags = []) constructor
{
	head = q;
	answer = ans;
	tag = tags;
	difficulty = diff
};

function question_list()
{
	//DIFF IS: 0 ULTRA EASY, 1 EASY, 2 MEDIUM, 3 HARD, 4 VERY HARD
	var _id = 0;
	q[_id] = new question("En qué año se creó la bandera argentina", ["1812", "1814", "1810", "1816", "1815", "1809"], 1)
	
	_id++
	q[_id] = new question("Cuánto tiempo duró la Guerra de Malvinas", ["74 días", "81 días", "62 días", "55 días", "2 años", "1 año"], 2)
	
	_id++
	q[_id] = new question("En qué año comenzó la Guerra de Malvinas", ["1982", "1984", "1981", "1978", "2001", "1985"], 3)
	
	_id++
	q[_id] = new question("Quién creó la bandera argentina", ["Manuel Belgrano", "José de San Martín", "Domingo Faustino Sarmiento", "Juan Manuel de Rosas", "Zamba", "Remedios de Escalada"], 0)
	
	_id++
	q[_id] = new question("En qué fecha se declaró la independencia", ["9 de julio de 1816", "25 de mayo de 1810", "27 de febrero de 1812", "20 de junio de 1820", "14 de junio de 1852", "8 de julio de 1815"], 3)
	
	_id++
	q[_id] = new question("Qué ocurrió el 25 de mayo de 1810", ["Revolución y primer gobierno patrio", "Guerra de la Triple Alianza", "Se sancionó la constitución nacional", "Se fundó la Ciudad de Buenos Aires", "Se enfermó el caballo de San Martín", "Nace Mirtha Legrand"], 3)
	
	_id++
	q[_id] = new question("Cómo se llamó el primer gobierno patrio", ["Primera Junta", "Triple Alianza", "Séptimo Regimiento", "El Triunvirato", "No tuvo un nombre característico", "Gobierno Unitario"], 2)
	
	_id++
	q[_id] = new question("Quién fue el primer presidente de argentina", ["Bernardino Rivadavia", "Juan Manuel De Rosas", "Bartolomé Mitre", "Carlos Pellegrini", "Nicolás Avellaneda", "Hipólito Yrigoyen"], 2)
	
	_id++
	q[_id] = new question("Cuántos presidentes hubo en total en 2001", ["5", "4", "3", "6", "1","2"], 1)
	
	_id++
	q[_id] = new question("Qué guerra enfrentó a Argentina contra Paraguay, Brasil y Uruguay", ["Guerra de la Triple Alianza", "Batalla del Yi", "Guerra de Tarija", "Guerra Grande", "Invasión Argentina de Uruguay", "Guerra del Paraná"], 1)
	
	_id++
	q[_id] = new question("Cuál fué la medida denominada ´´Corralito´´", ["Restricción de retiro de efectivo de los bancos", "Bloqueo total de las cuentas bancarias", "Restricción a la compra/venta de dólares", "Congelamiento de los precios de los alimentos", "Nacionalización de bancos privados", "Importación de Helicópteros"], 2)
	
	_id++
	q[_id] = new question("Qué prócer es conocido como el “Padre de la Patria”", ["José de San Martín", "Manuel Belgrano", "Juan Manuel de Rosas", "Juana Azurduy", "Mariano Moreno", "El Niño que lo Sabe Todo"], 0)
	
	_id++
	q[_id] = new question("En qué año murió José de San Martín", ["1850", "1857", "1835", "1820", "1848", "1845"], 1)
	
	_id++
	q[_id] = new question("Quién comenzó su presidencia en 1868", ["Domingo Faustino Sarmiento", "Simón Bolivar", "Hipólito Yrigoyen", "Bartolomé Mitre", "Juan Domingo Perón", "Mauricio Macri"], 3)
	
	_id++
	q[_id] = new question("Cómo se llamó el plan económico que reemplazó al austral por el peso", ["Plan de Convertibilidad", "Plan de Recambio", "Uno a Uno", "Plan Austral", "Plan de Pesificación", "Plan de Estabilización Monetaria"], 2)
	
	_id++
	q[_id] = new question("Qué evento produjo la Década Infame", ["Golpe de Estado", "Declive económico", "Implementación de una nueva ley", "Reforma constitucional", "Guerra civil", "Cierre a las importaciones"], 3)
	
	_id++
	q[_id] = new question("En qué año comenzó el primer gobierno de Juan Domingo Perón", ["1946", "1982", "1930", "1950", "1948", "1944"], 2);
	
	_id++
	q[_id] = new question("Qué suceso marcó el retorno de la democracia en 1983", ["Asunción de Raúl Alfonsín", "Finalización de la Guerra de Malvinas", "Renuncia de la Junta Militar", "Asunción de un gobierno de facto civil", "El inicio del juicio a las juntas", "Firma de un acuerdo de paz con Chile"], 3);	
	
	_id++
	q[_id] = new question("Qué dictadura gobernó la Argentina entre 1976 y 1983", ["Proceso de Reorganización Nacional", "Revolución Libertadora", "Dictadura de Onganía", "Proceso de Reestructuración", "La Banda Gangrena", "Prefectura"], 2);
	
	_id++
	q[_id] = new question("Sobre cuál de éstas avenidas queda el Obelisco", ["Avenida 9 de Julio", "Avenida de Mayo", "Avenia Santa Fe", "Avenida Pellegrini", "Avenida del Libertador", "Avenida Rivadavia"], 3);
	
	_id++
	q[_id] = new question("Qué forma tiene el Monumento a la Bandera", ["Forma de Barco", "No tiene forma particular", "Forma de carruaje", "Forma de Cañón", "Forma de Cara", "Forma de Obelisco"], 3);
	
	_id++
	q[_id] = new question("Dónde Desemboca el Río de la Plata", ["Océano Atlántico", "Océano Índico", "Océano Pacífico", "Océano Ártico", "Océano Satívo", "Océano Antártico"], 1);
	
	_id++
	q[_id] = new question("Qué países tienen frontera con Misiones", ["Brasil y Paraguay", "Brasil y Uruguay", "Paraguay, Brasil y Uruguay", "Paraguay", "Chile y Perú", "Brasil"], 2);
	
	_id++
	q[_id] = new question("Cuál es la capital de la provincia de Río Negro", ["Viedma", "Rawson", "Río Negro", "Resistencia", "Allen", "Cipolletti"], 1);
	
	_id++
	q[_id] = new question("Cuál es la provincia más grande de la Argentina", ["Buenos Aires", "Chaco", "Chubut", "Entre Ríos", "Corrientes", "Santa Fe"], 0);
	
	_id++
	q[_id] = new question("Cuál es la provincia más pequeña de la Argentina", ["Tucumán", "Jujuy", "San Luis", "San Juan", "La Pampa", "Neuquén"], 2);
	
	_id++
	q[_id] = new question("Cómo se llama la cordillera que recorre el oeste del país", ["Cordillera de los Andes", "La Gran Cordillera Divisoria", "Cordillera de los Alpes", "Los Apalaches", "Las Montañas Rocosas", "Los Cerros Picudos"], 0);
	
	_id++
	q[_id] = new question("En qué provincia se encuentra el Cerro Aconcagua", ["Mendoza", "Tucumán", "San Luis", "Córdoba", "Buenos Aires", "Misiones"], 1);
	
	_id++
	q[_id] = new question("Cuál es el río más largo de la Argentina", ["Río Paraná", "Río de la Plata", "Río Bermejo", "Río Colorado", "Río Uruguay", "Río Entre"], 0);
	
	_id++
	q[_id] = new question("Cuántas provincias atraviesa el Río Paraná", ["5", "4", "3", "2", "1", "6"], 3);
	
	_id++
	q[_id] = new question("Cómo se llama el lago más extenso del país", ["Lago Argentino", "Lago Nahuel Huapi", "Lago Viedma", "Lago San Martín", "Lago Futalaufquen", "Ruta de los 7 Lagos"], 3);
	
	_id++
	q[_id] = new question("En qué provincia se encuentra la Quebrada de Humahuaca", ["Jujuy", "Chaco", "Formosa", "Catamarca", "Santa Cruz", "La Rioja"], 3);
	
	_id++
	q[_id] = new question("Cómo se llama el desierto más grande del país", ["Desierto Patagónico", "Desierto del Monte", "Dunas de Tatón", "Salinas Grandes", "Cañon de Atuel", "Payunia"], 3);
	
	_id++
	q[_id] = new question("Cuál es la capital de la provincia de Misiones", ["Posadas", "Resistencia", "Rosario", "Santa Rosa", "Río Gallegos", "Paraná"], 1);
	
	_id++
	q[_id] = new question("En qué provincia se encuentran las Cataratas del Iguazú", ["Misiones", "Santiago del Estero", "Tucumán", "Chaco", "Catamarca", "La Pampa"], 1);
	
	_id++
	q[_id] = new question("Cuál es la capital de la provincia de Chubut", ["Rawson", "Viedma", "Santa Rosa", "Chubut", "La Plata", "Yucatán"], 2);
	
	_id++
	q[_id] = new question("Qué provincia argentina tiene más fronteras internacionales", ["Salta", "Misiones", "Buenos Aires", "Jujuy", "Formosa", "Santiago del Estero"], 2);
	
	_id++
	q[_id] = new question("Cuál es la capital de la provincia de Buenos Aires", ["La Plata", "Cerro Chico", "La Matanza", "Mar del Plata", "Quilmes", "Ciudad de Buenos Aires"], 0);
	
	_id++
	q[_id] = new question("En qué provincia se encuentra el Parque Nacional Los Glaciares", ["Santa Cruz", "Rio Negro", "Tierra del Fuego", "Chubut", "Neuquén", "Mendoza"], 3);
	
	_id++
	q[_id] = new question("Quien dijo la frase ´´Usted avaló la bomba a la AMIA´´", ["Mauro Viale", "Alberto Samid", "Alejandro Fantino", "Jorge Porcel", "Marcelo Tinelli", "Susana Gimenez"], 0);
	
	_id++
	q[_id] = new question("Si entra el chorro...", ["Lo llevás al lugar más recóndito de tu casa", "Lo amasijás en el patio", "Lo amasijás en la medianera", "Llamás a la policía", "Le disparás una sola vez", "Le das tus cosas de valor"], 0);
	
	_id++
	q[_id] = new question("Qué oficio ejercía el Atendedor de Boludos", ["Inspector", "Chofer", "Telefonista", "Cobrador", "Cocinero", "Vendedor"], 0);
	
	_id++
	q[_id] = new question("Qué apodo tenía Ricardo Fort", ["El Comandante", "El Capitán", "El Coronel", "El Teniente", "El Sargento", "El Cabo"], 0);
	
	_id++
	q[_id] = new question("Quién creó al personaje Bombita Rodríguez", ["Diego Capusotto", "Jorce Porcel", "La Mona Giménez", "Tato Borez", "Alberto Olmedo", "Hugo Varela"], 1);
	
	_id++
	q[_id] = new question("Cuál de estos discos no pertenece a Los Redonditos De Ricota", ["Polifemo", "Oktubre", "Gulp!", "Momo Sampler", "Stud Free Pub", "En Directo"], 3);
	
	_id++
	q[_id] = new question("Cuál de estos discos pertenece a Charly García", ["Oro", "Almendra", "Luzbelito", "Artaud", "Ruido Blanco", "En Concierto"], 3);
	
	_id++
	q[_id] = new question("Cuál de estos discos pertenece a Sumo", ["Llegando los Monos", "Narigón del Siglo", "Bailando en una pata", "Espíritu Combativo", "Mundo Guanaco", "Blues Local"], 3);
	
	_id++
	q[_id] = new question("A quién interpeta Marcelo de Bellis en Casados con Hijos", ["Dardo Fuseneco", "Coqui Argento", "Fernando Corpore", "Lalo", "No actuó en Casados con Hijos", "El hermano de Pepe Argento"], 1);
	
	_id++
	q[_id] = new question("Que cantante es conocido como El Potro", ["Rodrigo Bueno", "Juan Carlos Jiménez", "Camilo Villaruel", "Carlos Gardel", "Atahualpa Yupanqui", "Diego Torres"], 2);
	
	_id++
	q[_id] = new question("Quién de los siguientes no condujo Caiga Quien Caiga", ["Marcelo Tinelli", "Mario Pergolini", "Juan di Natale", "Eduardo de la Puente", "Roberto Pettinato", "Gonzalo Rodríguez"], 0);
	
	_id++
	q[_id] = new question("Quien condujo el programa televisivo ´´Minuto para Ganar´´", ["Marley", "Guido Kafka", "Julian Weich", "Marcelo Tinelli", "Roberto Pettinato", "Alejandro Szykula"], 1);
	
	_id++
	q[_id] = new question("Qué personaje habló sobre fabricar naves espaciales con las cuales podrías viajar desde argentina hasta asia en una hora", ["Carlos Menem", "De la Rúa", "Julio César", "Néstor Kirchner", "Mauricio Macri", "Cristina Kirchner"], 0);
	
	_id++
	q[_id] = new question("De qué piso se tiró charly garcía", ["Noveno", "Séptimo", "Cuarto", "Tercero", "Décimo", "Octavo"], 1);
	
	_id++
	q[_id] = new question("Qué humorista argentino interpretaba a Juan Carlos Batman", ["Alfredo Casero", "Jorge Porcel", "Juan Carlos Calabró", "Antonio Gasalla", "Luis Landriscina", "Alberto Olmedo"], 2);	
	
	_id++
	q[_id] = new question("Quién proclamó ser el ´´Louis Armstrong de la chota´´", ["Jorgito Porcel Jr.", "El Bananero", "Marcelo Tinelli", "Guido Kaczka", "Nik", "Luca Prodan"], 0);
	
	_id++
	q[_id] = new question("Que apodo le pusieron en taringa a uno de los hermanos Botbol", ["Herni", "Fercho", "Botubi", "Jorgito", "Niguno", "Pepe"], 3);
	
	_id++
	q[_id] = new question("Quien condujo el programa ´´Yo me quiero casar, y usted´´", ["Roberto Galán", "Pipo Mancera", "Mirtha Legrand", "Javier Portales", "Juan di Natale", "Cesar Mascetti"], 2);
	
	_id++
	q[_id] = new question("A qué parque llama la llama que llama en la famosa publicidad", ["Yellowstone", "Patricios", "Banff", "No menciona lugar", "Serengueti", "Iguazú"], 4);
	
	_id++
	q[_id] = new question("De dónde es originario el alfajor Capitán Del Espacio", ["Quilmes", "Avellaneda", "Lanús", "San Isidro", "Mar del Plata", "Tigre"], 3);
	
	_id++
	q[_id] = new question("En qué año se fundó la fábrica de Guaymallén", ["1945", "2003", "1980", "1972", "1897", "1924"], 4);
	
	_id++
	q[_id] = new question("Cuál es la infusión argentina por excelencia", ["El mate", "El café", "El té", "El Tereré", "El agua", "La soda"], 0);
	
	_id++
	q[_id] = new question("De qué país es originario el Fernet", ["Italia", "Argentina", "Francia", "España", "Alemania", "Finlandia"], 0);
	
	_id++
	q[_id] = new question("Por qué el potro toma el vino sin soda", ["Porque así pega más", "Porque no tiene bebidas con qué cortar", "Porque la vida es dura", "Porque se va de joda", "Porque es cordobés", "Así gasta menos"], 0);
	
	_id++
	q[_id] = new question("Quien compuso el tango que suena en la introducción de Los Simuladores", ["Astor Piazzolla", "Carlos Gardel", "Roberto Goyeneche", "Horacio Salgán", "Pablo Verón", "Tita Merello"], 1);
	
	_id++
	q[_id] = new question("Cuál fué el nombre anterior de las papas Lays", ["Frenchitas", "Sabritas", "Siempre fueron Lays", "Chipsy", "Margarita", "Smith's"], 2);
	
	_id++
	q[_id] = new question("Cuál de los siguientes personajes no aparece en Hijitus", ["Isidoro Cañones", "Larguirucho", "Bruja Cachavacha", "Serrucho", "Anteojito", "Trapito"], 0);
	
	_id++
	q[_id] = new question("Cuál de estos personajes no fue creado por un argentino", ["Condorito", "Langostino", "Boogie el Aceitoso", "Clemente", "Mafalda", "Piturro"], 1);
	
	_id++
	q[_id] = new question("De qué cuadro de fútbol es fanático el actor que protagonizó a Mario Santos en Los Simuladores", ["Estudiantes de La Plata", "Boca Juniors", "River Plate", "Aldosivi", "Tigre", "San Lorenzo"], 4);
	
	_id++
	q[_id] = new question("Cuál es el nombre de la primera animación del mundo, creada en Argentina", ["El Apóstol", "El Arca", "Patoruzito: La gran aventura", "Mercano, el marciano", "Manuelita", "Metegol"], 1);
	
	_id++
	q[_id] = new question("En qué año Argentina ganó su primer Mundial de fútbol", ["1978", "1982", "1986", "1962", "1974", "1954"], 1);
	
	_id++
	q[_id] = new question("Qué número de camiseta usaba Diego Maradona en el Mundial 86", ["10", "9", "6", "4", "12", "1"], 0);
	
	_id++
	q[_id] = new question("Qué club ganó más Copas Libertadores en Argentina", ["Independiente", "Racing", "Boca Juniors", "River Plate", "Club Atlético Tucumán", "Club Atlético Aldosivi"], 2);
	
	_id++
	q[_id] = new question("Cuáles fueron los puntajes finales en la final del mundial 2022, donde Argentina ganó la copa mundial contra Francia", ["3-3 + Penales", "3-2", "2-2 + Penales", "1-0", "3-1", "4-4 + Penales"], 2);
	
	_id++
	q[_id] = new question("Qué jugador argentino es conocido como ´´La Pulga´´", ["Lionel Messi", "Ángel Di María", "Juan Sebastián Verón", "Emiliano Martínez", "Lionel Scaloni", "Cristiano Ronaldo"], 0);
	
	_id++
	q[_id] = new question("En qué ciudad se fundó el club Boca Juniors", ["Ciudad de Buenos Aires", "Santa fe", "Corrientes", "Catamarca", "Provincia de Buenos Aires", "Entre Ríos"], 0);
	
	_id++
	q[_id] = new question("Qué arquero fue clave en los penales del Mundial 2022", ["Emiliano Martínez", "Alisson Becker", "Alex Sandro", "Luis Enrique Martínez", "Mike Maignan", "Matz Sels"], 0);
	
	_id++
	q[_id] = new question("Qué selección eliminó a Argentina en el Mundial 2002", ["Inglaterra", "Suecia", "España", "Francia", "Suiza", "Portugal"], 2);
	
	_id++
	q[_id] = new question("Qué deporte practicaba Gabriela Sabatini", ["Tenis", "Voley", "Fútbol", "Basquet", "Rugby", "Ping Pong"], 2);
	
	_id++
	q[_id] = new question("En qué club debutó Lionel Messi profesionalmente", ["FC Barcelona", "Manchester United", "Inter Miami CF", "Paris Saint Germain", "Bayern Múnich", "Newell's Old Boys"], 0);
	
	_id++
	q[_id] = new question("Qué equipo argentino tiene el estadio conocido como El Monumental", ["River Plate", "Boca Juniors", "Aldosivi", "Tigre", "Estudiantes de La Plata", "Independiente"], 1);
	
	_id++
	q[_id] = new question("Qué piloto argentino ganó cinco títulos mundiales de Fórmula 1", ["Juan Manuel Fangio", "Carlos Reutemann", "José Froilán González", "Franco Colapinto", "Onofre Marimón", "Esteban Tuero"], 0);
	
	_id++
	q[_id] = new question("Cómo se llama el clásico entre Boca y River", ["El Superclásico", "Clásico Platense", "Clásico de Avellaneda", "Clásico Rosarino", "Clásico del Bajo Belgrano", "El Ultraclásico"], 0);
	
	_id++
	q[_id] = new question("Qué club argentino es llamado El Tiburón", ["Aldosivi", "Independiente", "Estudiantes de la Plata", "Excursionistas", "Rosario Central", "Racing"], 0);
	
	_id++
	q[_id] = new question("Qué selección venció Argentina en la final del Mundial 1986", ["Alemania Federal", "Francia", "Bélgica", "Inglaterra", "España", "Italia"], 2);
	
	_id++
	q[_id] = new question("Qué deporte hizo famosa a Luciana Aymar", ["Hockey Sobre Césped", "Voley", "Patinaje Sobre Hielo", "Ténis", "Fútbol Femenino", "Danza Clásica Competitiva"], 4);
	
	_id++
	q[_id] = new question("En qué año Argentina ganó la medalla de oro olímpica en fútbol por primera vez", ["2004", "2006", "1998", "2000", "2010", "2020"], 2);
	
	_id++
	q[_id] = new question("Qué club ganó el Torneo Apertura 2001", ["Racing Club", "Independiente", "Rosario Central", "Chacarita", "Ferrocarril Oeste", "Gimnasia y Esgrima"], 3);
	
	_id++
	q[_id] = new question("Qué jugador argentino es conocido como El Apache", ["Carlos Tevez", "Lionel Messi", "Nicolás Otamendi", "Juan Román Riquelme", "Gabriel Batistuta", "Mario Kempes"], 2);
	
	_id++
	q[_id] = new question("Qué selección venció Argentina en la final de la Copa América 2021", ["Brasil", "Colombia", "Chile", "Perú", "Uruguay", "Paraguay"], 1);
	
	_id++
	q[_id] = new question("Quién dirigió la pelicula El secreto de sus Ojos", ["Juan Jose Campanella", "Pablo Trapero", "Luis Puenzo", "Adrian Caetano", "Leonardo Favio", "Damián Szifron"], 2);
	
	_id++
	q[_id] = new question("Qué actor protagonizo El secreto de sus Ojos", ["Ricardo Darin", "Guillermo Francella", "Leonardo Sbaraglia", "Oscar Martinez", "Diego Peretti", "Joaquin Furriel"], 1);
	
	_id++
	q[_id] = new question("En que año gano el Oscar la pelicula La Historia Oficial", ["1986", "1984", "1988", "1990", "1982", "1979"], 4);
	
	_id++
	q[_id] = new question("Qué película argentina ganó el Oscar a mejor film extranjero en 1986", ["La historia oficial", "El secreto de sus ojos", "Camila", "Relatos salvajes", "Esperando la carroza", "Nueve reinas"], 1);
	
	_id++
	q[_id] = new question("Qué actor es conocido por su papel en El Clan", ["Guillermo Francella", "Ricardo Darin", "Oscar Martinez", "Leonardo Sbaraglia", "Pablo Echarri", "Diego Peretti"], 2);
	
	_id++
	q[_id] = new question("Qué actor protagonizó Nueve reinas", ["Ricardo Darin", "Federico Luppi", "Guillermo Francella", "Rodrigo de la Serna", "Juan Minujin", "German Palacios"], 1);
	
	_id++
	q[_id] = new question("Quién dirigió la pelicula Esperando la carroza", ["Alejandro Doria", "Juan Jose Campanella", "Hector Olivera", "Carlos Sorin", "Pablo Trapero", "Luis Puenzo"], 3);
	
	_id++
	q[_id] = new question("Qué actríz Argentina tuvo gran protagonismo en el cine de los 70", ["Graciela Borges", "Norma Aleandro", "China Zorrilla", "Mercedes Moran", "Cecilia Roth", "Valeria Bertuccelli"], 4);
	
	_id++
	q[_id] = new question("Cuál pelicula Argentina está basada en hechos ocurridos durante la dictadura", ["La noche de los lápices", "Relatos Salvajes", "Nueve Reinas", "El Ciudadano Ilustre", "Pizza, Birra, Faso", "Tiempo de valientes"], 1);
	
	_id++
	q[_id] = new question("Quién fué presidente de Argentina durante la pandemia de COVID 19",["Alberto Fernandez", "Mauricio Macri", "Cristina Kirchner", "Javier Milei", "Eduardo Duhalde", "Nestor Kirchner"], 1);

	_id++
	q[_id] = new question("Cuál es la moneda oficial de Argentina", ["Peso Argentino", "Peso Ley", "Austral", "Dolar Argentino", "Peso Federal", "Patacon"], 0);
	
	_id++
	q[_id] = new question("Qué institución emite la moneda en Argentina", ["Banco Central", "Casa de la Moneda", "Ministerio de Economía", "INDEC", "AFIP", "ANSES"], 2);
	
	_id++
	q[_id] = new question("Cómo se llama el conteo oficial de población en el país", ["Censo Nacional", "Registro Civil", "Padrón Electoral", "Encuesta Permanente", "Relevamiento Social", "Estadistica Federal"], 1);
	
	_id++
	q[_id] = new question("Qué organismo mide la inflación en Argentina", ["INDEC", "AFIP", "BCRA", "ANSES", "Ministerio de Economía", "SENASA"], 3);
	
	_id++
	q[_id] = new question("En qué año se aprobo el matrimonio igualitario en Argentina", ["2010", "2008", "2012", "2014", "2006", "2016"], 2);
	
	_id++
	q[_id] = new question("Qué sistema se utiliza para pagar el transporte publico", ["SUBE", "Mercado Pago", "Tarjeta Federal", "Monedero", "Boleto Unico", "Visa"], 0);
	
	_id++ 
	q[_id] = new question("Que plan fijó el peso argentino al dolar en los 90's", ["Plan de Convertibilidad", "Plan Austral", "Plan Primavera", "Plan Bonex", "Plan Economico Federal", "Plan Uno a Uno Plus"], 1);
	
	_id++
	q[_id] = new question("Qué empresa histórica brinda el servicio postal", ["Correo Argentino", "OCA", "Andreani", "FedEx", "DHL", "Correo Federal"], 1);
	
	_id++
	q[_id] = new question("Qué evento define quién sera presidente", ["Elecciones presidenciales", "Referendum", "Censo", "Asamblea", "Debate publico", "Consulta popular"], 0);

	_id++
	q[_id] = new question("Cuál de las siguientes opciones es buena práctica a la hora de preparar un mate", ["Dejar hueco para vertir el agua", "Revolverlo con la bombilla", "Ponerle agua hirviendo", "Añadirle pistacho para saborizar", "Ponerle poca yerba", "Frotar el mate para la buena suerte"], 4);
	
	_id++
	q[_id] = new question("Qué se come tradicionalmente los 29", ["Ñoquis", "Pizza", "Empanadas", "Asado", "Milanesas", "Fideos"], 2);
	
	_id++
	q[_id] = new question("Cómo se le dice al autobús en Argentina", ["Bondi", "Micro", "Omnibus", "Bus", "Camion", "Tranvia"], 0);
	
	_id++
	q[_id] = new question("Cómo se llama el momento que hay entre clases en la escuela",["Recreo", "Descanso largo", "Intervalo", "Pausa", "Break", "Tiempo libre"], 1);
	
	_id++
	q[_id] = new question("Cómo se llama el sorbete del mate", ["Bombilla", "Pico", "Caña", "Canuto", "Tubo", "Filtro"], 0);
	
	_id++
	q[_id] = new question("Cuál de estos postres clásicos se elabora con galletitas y dulce de leche", ["Chocotorta", "Flan", "Budin", "Tiramisu", "Helado", "Pastafrola"], 2);
	
	_id++
	q[_id] = new question("Cuál de estos sandwiches es más típico en la cancha",["Choripán", "Hamburguesa", "Pancho", "Bondiola", "Milanesa", "Lomito"], 2);
	
	_id++
	q[_id] = new question("Qué significa estar en el horno", ["Estar en problemas", "Tener calor", "Estar cansado", "Estar enfermo", "Estar borracho", "Estar feliz"], 1);
	
	_id++
	q[_id] = new question("Qué se hace generalmente antes de salir a una fiesta", ["Previa", "Siesta", "Cena formal", "Reunion laboral", "Entrenamiento", "Estudio"], 2);

	_id++
	q[_id] = new question("Qué se dice cuando algo esta desordenado", ["Un quilombo", "Un lujo", "Un golazo", "Un bajon", "Un embole", "Una joyita"], 1);
	
	_id++
	q[_id] = new question("Cuál de estos animales no se utiliza para referirse coloquialmente hacia una persona", ["Gecko", "Gato", "Burro", "Loro", "Rata", "Chancho"], 3);
	
	_id++
	q[_id] = new question("Cuál de los siguientes géneros musicales no tiene raíces en Argentina", ["Huayno", "Chamamé", "Zamba", "Murga", "Gato", "Cueca"], 4);
	
	_id++
	q[_id] = new question("Cuántos colores tiene la bandera argentina, contando el sol de mayo", ["4", "2", "3", "5", "1", "6"], 0);
	
	_id++
	q[_id] = new question("Qué es la provoleta", ["Un queso", "Un tipo de carne", "Una ciudad", "Un baile", "Un álbum", "Una ley"], 0);
	
	_id++
	//q[_id] = new question("", ["", "", "", "", "", ""], 0);
	
}

function new_question()
{
	//Reset used variables
	game.ans_selected	= -1;
	game.ans_chosen		= -1;
	game.answers		= 4;
	game.can_choose		= true;
	game.out_timer		= 4;
	game.button_scale	= 1;
	game.button_angle	= 0;
	game.played_sound	= false;
	
	var _cardMult = [game.card[0]+1, 1, 1];
	_cardMult[2] = game.card[2] ? 3 : 1;
	_cardMult[1] = game.card[1] ? 3 : 1;
	
	game.card = [false, false, false];
	
	if(game.question_win)
	{
		game.prize += arr_prize[game.difficulty] *_cardMult[0] *_cardMult[1] *_cardMult[2];
		game.progress++;
		game.difficulty = floor(game.progress / 4);
	}
	else
	{
		game.hp --;
		game.progress --;
		game.prize -= arr_prize[game.difficulty] *_cardMult[0] *_cardMult[1] *_cardMult[2] *2;
		
		game.difficulty = floor(game.progress / 4);
		if(game.prize < 0){game.prize = 0};
	};
	game.progress = clamp(game.progress, 1, 17);
	game.question_win = false;
	
	switch_pool();
	switch_question();
	switch_answer_order();
};

function reset_game()
{
	question_list();
	game_struct();
}

function switch_pool(surpass_if = false)
{
	var _cond = surpass_if
	if(!surpass_if)
	{
		_cond = (game.difficulty != current_pool[game.cur_question].difficulty)
	}
	
	if(current_pool != [])
	{
		array_delete(current_pool, game.cur_question, 1);
	}

	if(_cond)
	{
		current_pool = []
		for(i = 0; i < array_length(q); i++)
		{
			if(q[i].difficulty = game.difficulty)
			{
				array_push(current_pool, q[i])
			};
		};
	};
};

function switch_answer_order()
{
	var _pool = current_pool
	var _is_correct_available = false;
	answer_order = array_shuffle(_pool[game.cur_question].answer);
	
	for(i = 0; i < game.answers; i++)
	{
		if(answer_order[i] == _pool[game.cur_question].answer[0])
		{
			_is_correct_available = true;
		};
	};

	while(!_is_correct_available)
	{
		answer_order = array_shuffle(_pool[game.cur_question].answer);

		for(i = 0; i < game.answers; i++)
		{
			if(answer_order[i] == _pool[game.cur_question].answer[0])
			{
				_is_correct_available = true;
			};
		};
	};
};

function switch_question()
{
	var _num = irandom(array_length(current_pool)-1)
	game.cur_question = _num;
}