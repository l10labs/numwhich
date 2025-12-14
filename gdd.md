# Number Guessing Game - Game Design Document

## Overview
A simple single-player number guessing game built with Odin and Raylib. The player must guess a randomly generated target number within a fixed range.

## Core Mechanics

### Objective
Guess the hidden target number (0-10) using directional hints.

### Gameplay Loop
1. Game generates a random target number (0-10)
2. Player adjusts their guess using arrow keys
3. Player confirms guess with SPACE
4. Game provides feedback: "Too low!", "Too high!", or "Correct!"
5. On correct guess, player can restart with R key

## Controls
| Input | Action |
|-------|--------|
| LEFT Arrow | Decrease guess by 1 |
| RIGHT Arrow | Increase guess by 1 |
| SPACE | Submit guess |
| R | Restart game (after winning) |

## Game State
- **Target**: Hidden random number (0-10)
- **Guess**: Player's current selection (starts at 0)
- **Message**: Feedback text displayed to player
- **Won**: Victory flag that locks guessing and enables restart

## Visual Design

### Layout (800x600 window)
- **Title** (Y:100): "Guess between 0-10"
- **Current Guess** (Y:220): Large number display
- **Controls** (Y:340-370): Input instructions
- **Message** (Y:480): Feedback area

### Feedback Animation
- Wrong guesses display red text that fades out over 1 second
- Text scales up slightly (30%) as it fades
- Correct guess shows persistent green message

## Technical Notes
- Built with Raylib for rendering
- Frame-independent timing for animations
- Centered text rendering for all UI elements
