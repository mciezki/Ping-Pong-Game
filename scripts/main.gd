extends Node

static var isGameStarted := false
static var hasAnyoneWon := false 
static var hasPlayerWon := false

func _ready() -> void:
	get_tree().paused = true

func start_game() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene();
	hasAnyoneWon = false
	isGameStarted = true
	
func finish_game(isPlayerWinner: bool) -> void:
	setup_winner(isPlayerWinner)
	hasAnyoneWon = true
	get_tree().paused = true
	
func setup_winner(isPlayerWinner: bool) -> void:
	hasPlayerWon = isPlayerWinner
