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
			"tom", "boi", "ceu", "cal", "sal", "vez"
		],
		Difficulty.MEDIUM: [
			"vida", "amor", "casa", "bola", "gato", "mesa", "livro",
			"porta", "tarde", "noite", "flor", "tempo", "peixe", "tigre",
			"pedra", "verde", "bosque", "campo", "heroi", "barco",
			"fogo", "vento", "forte", "tropa", "bravo", "prata", "terra",
			"ponte", "chuva", "estrela"
		],
		Difficulty.HARD: [
			"floresta", "montanha", "amizade", "coracao", "cidade",
			"janela", "castelo", "dragao", "guerreiro", "familia",
			"aventura", "horizonte", "campeao", "liberdade", "tempestade",
			"cavaleiro", "princesa", "tesouro", "diamante", "cristal"
		]
	},
	Language.EN: {
		Difficulty.EASY: [
			"sun", "sea", "sky", "run", "fly", "red", "big", "hot",
			"cat", "dog", "hat", "map", "cup", "key", "box", "pen",
			"far", "win", "low", "net", "bat", "fog", "gem", "axe",
			"bow", "log", "pit", "ray", "tip", "web"
		],
		Difficulty.MEDIUM: [
			"fire", "tree", "lake", "wind", "sword", "magic", "stone",
			"water", "horse", "eagle", "storm", "tower", "brave", "heart",
			"night", "house", "cloud", "blade", "flame", "frost",
			"arrow", "guard", "witch", "spell", "ghost", "ridge", "cliff",
			"drift", "forge", "trail"
		],
		Difficulty.HARD: [
			"dragon", "castle", "forest", "warrior", "thunder", "kingdom",
			"diamond", "crystal", "monster", "treasure", "mountain",
			"champion", "guardian", "lightning", "adventure", "frontier",
			"blizzard", "dungeon", "fortress", "conquest"
		]
	}
}

func get_word(language: Language, difficulty: Difficulty) -> String:
	return (_WORDS[language][difficulty] as Array).pick_random()
