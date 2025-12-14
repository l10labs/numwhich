package main

import "core:math/rand"
import rl "vendor:raylib"

// =============================================================================
// Main
// =============================================================================

main :: proc() {
	// Initialization (before game loop)
	init_window()
	defer rl.CloseWindow()
	state := init_game_state()

	// Game loop (every frame)
	for !rl.WindowShouldClose() {
		dt := get_frame_time()
		update_message_timer(&state, dt)
		handle_input(&state)

		begin_drawing()
		clear_background()
		draw_title()
		draw_guess(state.guess)
		draw_controls()
		draw_message(&state)
		end_drawing()
	}
}

// =============================================================================
// Constants
// =============================================================================

WIDTH :: 800
HEIGHT :: 600

MIN_GUESS :: 0
MAX_GUESS :: 10

MESSAGE_DURATION :: 1.0
MESSAGE_SCALE_FACTOR :: 0.3

// Y positions for UI elements
TITLE_Y :: 100
GUESS_Y :: 220
CONTROLS_Y :: 340
CONFIRM_Y :: 370
MESSAGE_Y :: 480

// Font sizes
TITLE_FONT_SIZE :: 32
GUESS_FONT_SIZE :: 72
CONTROLS_FONT_SIZE :: 20
MESSAGE_FONT_SIZE :: 28

// =============================================================================
// Game State
// =============================================================================

Game_State :: struct {
	target:        i32,
	guess:         i32,
	message:       cstring,
	message_timer: f32,
	won:           bool,
}

// =============================================================================
// Initialization Procs (called before game loop)
// =============================================================================

init_window :: proc() {
	rl.InitWindow(WIDTH, HEIGHT, "Number Guessing Game")
}

init_game_state :: proc() -> Game_State {
	return Game_State {
		target        = rand.int31_max(MAX_GUESS + 1),
		guess         = 0,
		message       = "",
		message_timer = 0,
		won           = false,
	}
}

// =============================================================================
// Update Procs (called every frame)
// =============================================================================

get_frame_time :: proc() -> f32 {
	return rl.GetFrameTime()
}

update_message_timer :: proc(state: ^Game_State, dt: f32) {
	if state.message_timer > 0 {
		state.message_timer -= dt
	}
}

reset_game :: proc(state: ^Game_State) {
	state.target = rand.int31_max(MAX_GUESS + 1)
	state.guess = 0
	state.message = ""
	state.message_timer = 0
	state.won = false
}

// =============================================================================
// Input Handling
// =============================================================================

handle_input :: proc(state: ^Game_State) {
	// Adjust guess with arrow keys
	if rl.IsKeyPressed(.LEFT) && state.guess > MIN_GUESS {
		state.guess -= 1
	}
	if rl.IsKeyPressed(.RIGHT) && state.guess < MAX_GUESS {
		state.guess += 1
	}

	// Submit guess with space
	if rl.IsKeyPressed(.SPACE) && !state.won {
		check_guess(state)
	}

	// Restart game with R
	if rl.IsKeyPressed(.R) && state.won {
		reset_game(state)
	}
}

check_guess :: proc(state: ^Game_State) {
	if state.guess < state.target {
		state.message = "Too low!"
		state.message_timer = MESSAGE_DURATION
	} else if state.guess > state.target {
		state.message = "Too high!"
		state.message_timer = MESSAGE_DURATION
	} else {
		state.message = "Correct! Press R to restart"
		state.won = true
	}
}

// =============================================================================
// Rendering
// =============================================================================

draw_centered_text :: proc(text: cstring, y, font_size: i32, color: rl.Color) {
	x := (WIDTH - rl.MeasureText(text, font_size)) / 2
	rl.DrawText(text, x, y, font_size, color)
}

clear_background :: proc() {
	rl.ClearBackground(rl.RAYWHITE)
}

draw_title :: proc() {
	draw_centered_text("Guess between 0-10", TITLE_Y, TITLE_FONT_SIZE, rl.DARKGRAY)
}

draw_guess :: proc(guess: i32) {
	draw_centered_text(rl.TextFormat("%d", guess), GUESS_Y, GUESS_FONT_SIZE, rl.BLACK)
}

draw_controls :: proc() {
	draw_centered_text("<- LEFT | RIGHT ->", CONTROLS_Y, CONTROLS_FONT_SIZE, rl.GRAY)
	draw_centered_text("SPACE to confirm", CONFIRM_Y, CONTROLS_FONT_SIZE, rl.GRAY)
}

draw_message :: proc(state: ^Game_State) {
	if state.won {
		draw_centered_text(state.message, MESSAGE_Y, MESSAGE_FONT_SIZE, rl.GREEN)
	} else if state.message_timer > 0 {
		draw_animated_message(state.message, state.message_timer)
	}
}

begin_drawing :: proc() {
	rl.BeginDrawing()
}

end_drawing :: proc() {
	rl.EndDrawing()
}

draw_animated_message :: proc(message: cstring, timer: f32) {
	alpha := u8(255 * (timer / MESSAGE_DURATION))
	scale := 1.0 + (MESSAGE_DURATION - timer) * MESSAGE_SCALE_FACTOR
	font_size := i32(f32(MESSAGE_FONT_SIZE) * scale)
	color := rl.Color{200, 0, 0, alpha}
	draw_centered_text(message, MESSAGE_Y, font_size, color)
}


