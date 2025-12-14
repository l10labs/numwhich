package main

import "core:math/rand"
import rl "vendor:raylib"

WIDTH :: 800
HEIGHT :: 600

draw_centered_text :: proc(text: cstring, y, font_size: i32, color: rl.Color) {
	x := (WIDTH - rl.MeasureText(text, font_size)) / 2
	rl.DrawText(text, x, y, font_size, color)
}

main :: proc() {
	rl.InitWindow(WIDTH, HEIGHT, "Number Guessing Game")
	defer rl.CloseWindow()

	target := rand.int31_max(11)  // 0-10
	guess: i32 = 0
	message: cstring = ""
	message_timer: f32 = 0
	won := false

	for !rl.WindowShouldClose() {
		dt := rl.GetFrameTime()

		// Update timer
		if message_timer > 0 {
			message_timer -= dt
		}

		// Input
		if rl.IsKeyPressed(.LEFT) && guess > 0 {
			guess -= 1
		}
		if rl.IsKeyPressed(.RIGHT) && guess < 10 {
			guess += 1
		}
		if rl.IsKeyPressed(.SPACE) && !won {
			if guess < target {
				message = "Too low!"
				message_timer = 1.0
			} else if guess > target {
				message = "Too high!"
				message_timer = 1.0
			} else {
				message = "Correct! Press R to restart"
				won = true
			}
		}
		if rl.IsKeyPressed(.R) && won {
			target = rand.int31_max(11)
			guess = 0
			message = ""
			message_timer = 0
			won = false
		}

		// Draw
		rl.BeginDrawing()
		defer rl.EndDrawing()

		rl.ClearBackground(rl.RAYWHITE)

		draw_centered_text("Guess between 0-10", 100, 32, rl.DARKGRAY)
		draw_centered_text(rl.TextFormat("%d", guess), 220, 72, rl.BLACK)
		draw_centered_text("<- LEFT | RIGHT ->", 340, 20, rl.GRAY)
		draw_centered_text("SPACE to confirm", 370, 20, rl.GRAY)

		if won {
			draw_centered_text(message, 480, 28, rl.GREEN)
		} else if message_timer > 0 {
			// Fade out and scale animation
			alpha := u8(255 * (message_timer / 1.0))
			scale := 1.0 + (1.0 - message_timer) * 0.3
			font_size := i32(28 * scale)
			color := rl.Color{200, 0, 0, alpha}
			draw_centered_text(message, 480, font_size, color)
		}
	}
}
