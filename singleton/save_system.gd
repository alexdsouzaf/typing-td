extends Node

const path: String = "user://AutoSave.tres"

var save_model: SaveModel


func _ready() -> void:
	save_model = SaveModel.new()

func load_data() -> void:
	if not FileAccess.file_exists(path):
		ResourceSaver.save(save_model, path)

	save_model = ResourceLoader.load(path, "", ResourceLoader.CacheMode.CACHE_MODE_IGNORE)

func save_data() -> void:
	ResourceSaver.save(save_model, path)
