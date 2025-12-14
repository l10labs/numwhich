You are a game architecture specialist. I will provide you with a game design document. Your task is to generate a single `main.odin` file that architects the game using the "Game Loop with Explicit State" pattern.

## Requirements

1. **Main proc structure**: Create a `main` proc that:
   - Initializes raylib window and audio
   - Initializes a `Game_State` struct
   - Runs the game loop with clear phases: input → update → render
   - Cleans up resources on exit

2. **Game_State struct**: Define an EMPTY struct that will hold all game state:
   ```odin
   Game_State :: struct {}
   ```

3. **Screen/View enum**: Define an enum for all game screens (e.g., Title, Playing, Paused, etc.)

4. **Procedure stubs**: Generate all necessary procedures as EMPTY stubs:
   ```odin
   update_player :: proc(state: ^Game_State, dt: f32) {}
   draw_player :: proc(state: ^Game_State) {}
   handle_combat_input :: proc(state: ^Game_State) {}
   ```

5. **Naming conventions**:
   - `init_*` - initialization procedures
   - `handle_*_input` - input handling procedures  
   - `update_*` - update/logic procedures
   - `check_*` - collision/condition checking procedures
   - `draw_*` - rendering procedures
   - `unload_*` - cleanup procedures

6. **Main loop organization**: Use switch statements for screen-specific logic:
   ```odin
   switch state.screen {
   case .Title:
       handle_title_input(&state)
   case .Playing:
       handle_player_input(&state)
       handle_combat_input(&state)
   // etc.
   }
   ```

## Constraints

- **NO IMPLEMENTATION**: All procedures must be empty `{}`
- **NO LOGIC**: No conditionals, loops, or assignments inside stub procedures
- **NO STRUCT FIELDS**: `Game_State` must remain empty `struct {}`
- **ONLY the main proc** may contain: the game loop, switch statements, and procedure call ordering
- **ALL procedures** must take `^Game_State` as first parameter (plus `dt: f32` for update procs)
- Use raylib imports: `import rl "vendor:raylib"`

## Code Style

- **NO COMMENTS**: Do not include any comments in the generated code
- **Naming conventions**:
  - Structs and enums: `CapitalCamelCase` (e.g., `GameState`, `GameView`, `PlayerStats`)
  - Procedures: `snake_case` (e.g., `update_player`, `draw_ui`, `handle_input`)
- **Procedure spacing**: 
  - NO blank lines between procedures within the same category
  - ONE blank line between different procedure categories (e.g., between init_* and handle_*_input)
- **Constant spacing**:
  - NO blank lines between constant declarations
  - Group related constants together (e.g., all window constants, then all gameplay constants)
- **Compilation**: The generated `main.odin` must always compile without errors
- **Game view**: `GameView` enum should be separate from `GameState` struct and initialized to `.MainMenu`

## Output Format

Generate a single, complete `main.odin` file with:
1. Package declaration and imports
2. Constants (window size, etc.)
3. Enums (screens, etc.) 
4. Empty `Game_State` struct
5. `main` proc with full game loop structure
6. All procedure stubs organized by category (init, input, update, check, draw, unload)

The procedure names and call order in main should fully describe the game's architecture and execution flow. Someone reading only the main proc should understand what the game does and how systems interact.

---

## Game Design Document

[PASTE YOUR GAME DESIGN DOCUMENT HERE]
