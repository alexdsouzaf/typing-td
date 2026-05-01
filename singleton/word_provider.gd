class_name WordProvider
extends RefCounted

enum Language { PT_BR, EN }
enum Difficulty { EASY, MEDIUM, HARD }

const _WORDS: Dictionary = {
	Language.PT_BR: {
		Difficulty.EASY: [
			"sol", "lua", "mar", "rio", "mel", "paz", "rei", "lar",
			"voz", "cor", "bem", "dom", "lei", "dia", "dar", "ser",
			"ter", "ver", "por", "boa", "luz", "fio", "mao", "pao",
			"tom", "boi", "ceu", "cal", "sal", "vez",
			"nao", "sim", "par", "mau", "fim", "bom", "nos", "ato",
			"eco", "ela", "ele", "gas", "gol", "tio", "voo", "sai",
			"vai", "rua", "era", "foi", "asa", "ego", "faz", "ira",
			"uns", "pes", "oca", "duo", "ole", "avo", "tua", "mas",
			"cru", "aro", "cap", "ema", "ima", "ode", "pro", "vis"
		],
		Difficulty.MEDIUM: [
			"vida", "amor", "casa", "bola", "gato", "mesa", "livro",
			"porta", "tarde", "noite", "flor", "tempo", "peixe", "tigre",
			"pedra", "verde", "bosque", "campo", "heroi", "barco",
			"fogo", "vento", "forte", "tropa", "bravo", "prata", "terra",
			"ponte", "chuva", "estrela",
			"agua", "arco", "arma", "arte", "azul", "belo", "boca",
			"bota", "cana", "caro", "corda", "corvo", "dente", "faca",
			"fada", "festa", "filho", "folha", "fonte", "forma", "fruta",
			"garra", "gelo", "grupo", "lenha", "letra", "lobo", "luta",
			"manha", "mapa", "moeda", "monte", "mundo", "navio", "nuvem",
			"ondas", "passo", "perna", "pista", "plano", "poder", "polvo",
			"preto", "queda", "raio", "rede", "reino", "rocha", "roupa",
			"sabor", "salto", "sangue", "selva", "sonho", "sorte", "suave",
			"tela", "tenda", "teto", "trevo"
		],
		Difficulty.HARD: [
			"floresta", "montanha", "amizade", "coracao", "cidade",
			"janela", "castelo", "dragao", "guerreiro", "familia",
			"aventura", "horizonte", "campeao", "liberdade", "tempestade",
			"cavaleiro", "princesa", "tesouro", "diamante", "cristal",
			"abismo", "ardente", "arquivo", "arsenal", "artista", "assalto",
			"audacia", "aurora", "avenida", "bandeira", "barreira", "batalha",
			"beleza", "bravura", "caminho", "campanha", "capitao", "catarata",
			"cavalgar", "circulo", "clareza", "cobertura", "combate", "conquista",
			"coragem", "criatura", "declarar", "demonio", "desafio", "deserto",
			"destino", "doutrina", "eclipse", "elegante", "emblema", "encontro",
			"escudo", "espanto", "espirito", "estrada", "exercito", "fantasia",
			"fazenda", "filhote", "fortuna", "fronteira", "gigante", "glorioso",
			"governo", "grandeza", "guardiao", "harmonia", "historia", "iluminar",
			"impacto", "imperial", "incendio", "inimigo", "inspirar", "jornada",
			"labirinto", "lanceiro", "legenda", "lendario"
		]
	},
	Language.EN: {
		Difficulty.EASY: [
			"sun", "sea", "sky", "run", "fly", "red", "big", "hot",
			"cat", "dog", "hat", "map", "cup", "key", "box", "pen",
			"far", "win", "low", "net", "bat", "fog", "gem", "axe",
			"bow", "log", "pit", "ray", "tip", "web",
			"air", "arm", "art", "bay", "bed", "bee", "bug", "car",
			"cow", "cut", "ear", "eat", "egg", "end", "eye", "fun",
			"fur", "god", "gun", "ham", "hit", "hug", "ice", "ink",
			"jam", "jet", "joy", "kid", "law", "leg", "man", "mud",
			"nut", "oak", "owl", "pea", "pig", "rat", "rye", "saw",
			"sit", "son", "tan", "tie", "toe", "toy", "wax", "way",
			"wet", "zip", "zoo"
		],
		Difficulty.MEDIUM: [
			"fire", "tree", "lake", "wind", "sword", "magic", "stone",
			"water", "horse", "eagle", "storm", "tower", "brave", "heart",
			"night", "house", "cloud", "blade", "flame", "frost",
			"arrow", "guard", "witch", "spell", "ghost", "ridge", "cliff",
			"drift", "forge", "trail",
			"arch", "army", "bear", "bird", "cave", "crow", "dawn",
			"deer", "drum", "dusk", "fall", "fate", "fear", "flag",
			"free", "gold", "hand", "hard", "hero", "hill", "home",
			"hope", "iron", "jade", "keen", "king", "land", "mist",
			"moon", "mind", "peak", "rise", "rock", "sage", "salt",
			"soul", "star", "tide", "void", "wall", "wild", "wolf",
			"wood", "wrath", "zeal"
		],
		Difficulty.HARD: [
			"dragon", "castle", "forest", "warrior", "thunder", "kingdom",
			"diamond", "crystal", "monster", "treasure", "mountain",
			"champion", "guardian", "lightning", "adventure", "frontier",
			"blizzard", "dungeon", "fortress", "conquest",
			"ancient", "basilisk", "betrayal", "colossus", "covenant",
			"crusader", "elemental", "enchanted", "eternal", "fearless",
			"firestorm", "forgotten", "gargoyle", "hallowed", "harbinger",
			"immortal", "juggernaut", "labyrinth", "leviathan", "marauder",
			"minotaur", "nightfall", "oblivion", "overlord", "pathfinder",
			"phantom", "predator", "prophecy", "relentless", "sorcerer",
			"sovereign", "specter", "summoner", "templar", "twilight",
			"vanguard", "vengeance", "warlord", "whirlwind"
		]
	}
}

func get_word(language: Language, difficulty: Difficulty) -> String:
	return (_WORDS[language][difficulty] as Array).pick_random()
