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

GameState :: struct {
	target:         i32,     // Hidden random number (0-10)
	guess:          i32,     // Player's current selection
	message:        cstring, // Feedback text displayed to player
	feedback_timer: f32,     // Timer for fade animation
	is_correct:     bool,    // Whether the last guess was correct
}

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

init_game :: proc(state: ^GameState) {
	rl.SetRandomSeed(u32(rl.GetTime() * 1000))
	init_new_round(state)
}

init_new_round :: proc(state: ^GameState) {
	state.target = rl.GetRandomValue(MIN_NUMBER, MAX_NUMBER)
	state.guess = 0
	state.message = ""
	state.feedback_timer = 0
	state.is_correct = false
}

handle_main_menu_input :: proc(state: ^GameState, view: ^GameView) {
	if rl.IsKeyPressed(.SPACE) {
		init_new_round(state)
		view^ = .Playing
	}
}

handle_guess_input :: proc(state: ^GameState) {
	if rl.IsKeyPressed(.LEFT) {
		state.guess = max(state.guess - 1, MIN_NUMBER)
	}
	if rl.IsKeyPressed(.RIGHT) {
		state.guess = min(state.guess + 1, MAX_NUMBER)
	}
}

handle_submit_input :: proc(state: ^GameState, view: ^GameView) {
	if rl.IsKeyPressed(.SPACE) {
		check_guess(state)
		if state.is_correct {
			view^ = .Won
		}
	}
}

handle_restart_input :: proc(state: ^GameState, view: ^GameView) {
	if rl.IsKeyPressed(.R) {
		init_new_round(state)
		view^ = .Playing
	}
}

update_feedback_animation :: proc(state: ^GameState, dt: f32) {
	if state.feedback_timer > 0 {
		state.feedback_timer -= dt
		if state.feedback_timer < 0 {
			state.feedback_timer = 0
		}
	}
}

check_guess :: proc(state: ^GameState) {
	if state.guess < state.target {
		state.message = "Too low!"
		state.is_correct = false
		state.feedback_timer = FEEDBACK_FADE_DURATION
	} else if state.guess > state.target {
		state.message = "Too high!"
		state.is_correct = false
		state.feedback_timer = FEEDBACK_FADE_DURATION
	} else {
		state.message = "Correct!"
		state.is_correct = true
	}
}

draw_main_menu :: proc(state: ^GameState) {
	title :: "Number Guessing Game"
	title_font_size: i32 = 50
	title_width := rl.MeasureText(title, title_font_size)
	rl.DrawText(title, (WINDOW_WIDTH - title_width) / 2, 200, title_font_size, rl.DARKGRAY)

	prompt :: "Press SPACE to start"
	prompt_font_size: i32 = 30
	prompt_width := rl.MeasureText(prompt, prompt_font_size)
	rl.DrawText(prompt, (WINDOW_WIDTH - prompt_width) / 2, 350, prompt_font_size, rl.GRAY)
}

draw_title :: proc(state: ^GameState) {
	title :: "Guess between 0-10"
	font_size: i32 = 40
	text_width := rl.MeasureText(title, font_size)
	rl.DrawText(title, (WINDOW_WIDTH - text_width) / 2, 100, font_size, rl.DARKGRAY)
}

draw_current_guess :: proc(state: ^GameState) {
	text := rl.TextFormat("%d", state.guess)
	font_size: i32 = 100
	text_width := rl.MeasureText(text, font_size)
	rl.DrawText(text, (WINDOW_WIDTH - text_width) / 2, 220, font_size, rl.DARKBLUE)
}

draw_controls :: proc(state: ^GameState) {
	line1 :: "LEFT/RIGHT: Adjust guess"
	line2 :: "SPACE: Submit guess"
	font_size: i32 = 20

	line1_width := rl.MeasureText(line1, font_size)
	line2_width := rl.MeasureText(line2, font_size)

	rl.DrawText(line1, (WINDOW_WIDTH - line1_width) / 2, 340, font_size, rl.GRAY)
	rl.DrawText(line2, (WINDOW_WIDTH - line2_width) / 2, 370, font_size, rl.GRAY)
}

draw_feedback_message :: proc(state: ^GameState) {
	if state.feedback_timer <= 0 {
		return
	}

	// Calculate fade progress (1.0 at start -> 0.0 at end)
	t := state.feedback_timer / FEEDBACK_FADE_DURATION

	// Alpha fades from 255 to 0
	alpha := u8(255.0 * t)

	// Scale increases from 1.0 to 1.3 as it fades
	scale: f32 = 1.0 + 0.3 * (1.0 - t)

	base_font_size: i32 = 30
	font_size := i32(f32(base_font_size) * scale)

	text_width := rl.MeasureText(state.message, font_size)
	color := rl.Color{255, 0, 0, alpha} // Red with fading alpha

	rl.DrawText(state.message, (WINDOW_WIDTH - text_width) / 2, 480, font_size, color)
}

draw_victory_message :: proc(state: ^GameState) {
	text :: "Correct!"
	font_size: i32 = 40
	text_width := rl.MeasureText(text, font_size)
	rl.DrawText(text, (WINDOW_WIDTH - text_width) / 2, 400, font_size, rl.GREEN)
}

draw_restart_prompt :: proc(state: ^GameState) {
	text :: "Press R to restart"
	font_size: i32 = 25
	text_width := rl.MeasureText(text, font_size)
	rl.DrawText(text, (WINDOW_WIDTH - text_width) / 2, 480, font_size, rl.GRAY)
}

unload_game :: proc(state: ^GameState) {
	// No resources to free in this simple game
}

