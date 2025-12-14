package main

import rl "vendor:raylib"

WINDOW_WIDTH :: 800
WINDOW_HEIGHT :: 600
WINDOW_TITLE :: "Number Guessing Game"
TARGET_FPS :: 60
MIN_NUMBER :: 0
MAX_NUMBER :: 10
FEEDBACK_FADE_DURATION :: 1.0

GameView :: enum {
	MainMenu,
	Playing,
	Won,
}

GameState :: struct {}

main :: proc() {
	rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, WINDOW_TITLE)
	rl.SetTargetFPS(TARGET_FPS)
	defer rl.CloseWindow()

	state: GameState
	view := GameView.MainMenu

	init_game(&state)

	for !rl.WindowShouldClose() {
		dt := rl.GetFrameTime()

		switch view {
		case .MainMenu:
			handle_main_menu_input(&state, &view)
		case .Playing:
			handle_guess_input(&state)
			handle_submit_input(&state, &view)
			update_feedback_animation(&state, dt)
		case .Won:
			handle_restart_input(&state, &view)
		}

		rl.BeginDrawing()
		rl.ClearBackground(rl.RAYWHITE)

		switch view {
		case .MainMenu:
			draw_main_menu(&state)
		case .Playing:
			draw_title(&state)
			draw_current_guess(&state)
			draw_controls(&state)
			draw_feedback_message(&state)
		case .Won:
			draw_title(&state)
			draw_current_guess(&state)
			draw_victory_message(&state)
			draw_restart_prompt(&state)
		}

		rl.EndDrawing()
	}

	unload_game(&state)
}

init_game :: proc(state: ^GameState) {}
init_new_round :: proc(state: ^GameState) {}

handle_main_menu_input :: proc(state: ^GameState, view: ^GameView) {}
handle_guess_input :: proc(state: ^GameState) {}
handle_submit_input :: proc(state: ^GameState, view: ^GameView) {}
handle_restart_input :: proc(state: ^GameState, view: ^GameView) {}

update_feedback_animation :: proc(state: ^GameState, dt: f32) {}

check_guess :: proc(state: ^GameState) {}

draw_main_menu :: proc(state: ^GameState) {}
draw_title :: proc(state: ^GameState) {}
draw_current_guess :: proc(state: ^GameState) {}
draw_controls :: proc(state: ^GameState) {}
draw_feedback_message :: proc(state: ^GameState) {}
draw_victory_message :: proc(state: ^GameState) {}
draw_restart_prompt :: proc(state: ^GameState) {}

unload_game :: proc(state: ^GameState) {}

